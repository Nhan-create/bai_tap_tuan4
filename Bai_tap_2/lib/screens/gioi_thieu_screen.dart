import 'package:flutter/material.dart';
import 'main_screen.dart';

class GioiThieuScreen extends StatelessWidget {
  const GioiThieuScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Banner
          Container(
            width: double.infinity, height: 160,
            color: kBlue,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(radius: 30, backgroundColor: Colors.white,
                    child: Text('H', style: TextStyle(color: kBlue,
                        fontSize: 28, fontWeight: FontWeight.bold))),
                SizedBox(height: 8),
                Text('Trường Đại học Công Thương TP. HCM',
                    style: TextStyle(color: Colors.white, fontSize: 13)),
                Text('HCMC University of Industry and Trade',
                    style: TextStyle(color: Colors.white70, fontSize: 10)),
              ],
            ),
          ),

          // Thông điệp
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFe8f0fb),
              borderRadius: BorderRadius.circular(10),
              border: const Border(left: BorderSide(color: kBlue, width: 3)),
            ),
            child: const Text(
              '"Phát triển nguồn nhân lực chất lượng cao phục vụ sự nghiệp công nghiệp hóa, hiện đại hóa đất nước."',
              style: TextStyle(fontSize: 13, color: kBlue, fontStyle: FontStyle.italic),
            ),
          ),

          // Thông tin
          _buildSection('Thông tin chung', [
            _InfoRow('📍', 'Địa chỉ', '140 Lê Trọng Tấn, Tây Thạnh, Tân Phú, TP.HCM'),
            _InfoRow('🏛️', 'Thành lập', 'Năm 1979 — Trực thuộc Bộ Công Thương'),
            _InfoRow('🎓', 'Sinh viên', 'Hơn 15.000 sinh viên đang theo học'),
            _InfoRow('🏆', 'Kiểm định', 'Đạt chuẩn kiểm định AUN-QA'),
          ]),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFe0e6f0)),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: const BoxDecoration(
              color: kBlue,
              borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
            ),
            child: Text(title, style: const TextStyle(color: Colors.white,
                fontSize: 13, fontWeight: FontWeight.w500)),
          ),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String icon, title, subtitle;
  const _InfoRow(this.icon, this.title, this.subtitle);
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Text(icon, style: const TextStyle(fontSize: 22)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500,
          fontSize: 13, color: kBlue)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
    );
  }
}