import 'package:flutter/material.dart';
import '/app_state.dart';
import '/custom_code/actions/index.dart' as actions;

class AppSettingPage extends StatefulWidget {
  const AppSettingPage({super.key});

  @override
  State<AppSettingPage> createState() => _AppSettingPageState();
}

class _AppSettingPageState extends State<AppSettingPage> {
  late TextEditingController _wsUrlController;
  late TextEditingController _logoUrlController;
  late String _gateFilter;

  @override
  void initState() {
    super.initState();
    _wsUrlController =
        TextEditingController(text: FFAppState().apsConnectWsUrl);
    _logoUrlController = TextEditingController(text: FFAppState().apsLogoUrl);
    _logoUrlController.addListener(() => setState(() {}));
    _gateFilter = FFAppState().apsGateFilter;
  }

  @override
  void dispose() {
    _wsUrlController.dispose();
    _logoUrlController.dispose();
    super.dispose();
  }

  void _save() {
    final oldWsUrl = FFAppState().apsConnectWsUrl;
    final newWsUrl = _wsUrlController.text.trim();

    FFAppState().update(() {
      FFAppState().apsConnectWsUrl = newWsUrl;
      FFAppState().apsGateFilter = _gateFilter;
      FFAppState().apsLogoUrl = _logoUrlController.text.trim();
    });

    // Reconnect WebSocket ถ้า URL เปลี่ยน
    if (oldWsUrl != newWsUrl) {
      actions.stopWebSocket();
      actions.connectWS();
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(oldWsUrl != newWsUrl
            ? 'Saved & Reconnecting to $newWsUrl'
            : 'Settings saved'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _reconnectWebSocket() {
    _save();
    actions.stopWebSocket();
    actions.connectWS();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Reconnecting to ${FFAppState().apsConnectWsUrl}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Setting'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            tooltip: 'Save',
            onPressed: _save,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // WebSocket URL
            _buildSectionHeader(Icons.link, 'WebSocket URL'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _wsUrlController,
              decoration: InputDecoration(
                hintText: 'ws://192.168.1.127:8000/ws',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.blueAccent),
                  tooltip: 'Reconnect WebSocket',
                  onPressed: _reconnectWebSocket,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Gate Filter
            _buildSectionHeader(Icons.door_front_door, 'Gate Filter'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _gateFilter,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              items: const [
                DropdownMenuItem(value: 'IN', child: Text('IN')),
                DropdownMenuItem(value: 'OUT', child: Text('OUT')),
                DropdownMenuItem(value: 'ALL', child: Text('ALL')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _gateFilter = value);
                  // มีผลทันที — ข้อมูล WS ที่เข้ามาจะ filter ตามค่าใหม่
                  FFAppState().update(() {
                    FFAppState().apsGateFilter = value;
                  });
                }
              },
            ),
            const SizedBox(height: 24),

            // Logo URL/Path
            _buildSectionHeader(Icons.image, 'Logo URL / Path'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _logoUrlController,
              decoration: InputDecoration(
                hintText: 'https://dvms.oss-ap-southeast-7.aliyuncs.com/logo/mahidol_logo2.png',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Logo preview
            _buildLogoPreview(),
            const SizedBox(height: 32),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _save,
                    icon: const Icon(Icons.save),
                    label: const Text('Save'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _reconnectWebSocket,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reconnect WS'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: Colors.blueAccent, size: 22),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildLogoPreview() {
    final logoPath = _logoUrlController.text.trim();
    if (logoPath.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: _buildLogoImage(logoPath),
      ),
    );
  }

  Widget _buildLogoImage(String path) {
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return Image.network(
        path,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const Center(
          child: Text('Cannot load image', style: TextStyle(color: Colors.red)),
        ),
      );
    }
    return Image.asset(
      path,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => const Center(
        child: Text('Asset not found', style: TextStyle(color: Colors.red)),
      ),
    );
  }
}
