import 'package:flutter/material.dart';

class PowerCard extends StatelessWidget {
  final String title; final String value; final IconData icon; final Color color;
  const PowerCard({super.key, required this.title, required this.value, required this.icon, required this.color});
  @override Widget build(BuildContext context) {
    double percent = double.tryParse(value) ?? 0;
    return Container(width: double.infinity, padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)]), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Icon(icon, color: color, size: 35), Text("$value%", style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold))]), const SizedBox(height: 10), Text(title, style: const TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.bold)), const SizedBox(height: 8), LinearProgressIndicator(value: percent / 100, backgroundColor: Colors.grey.withOpacity(0.2), color: color, minHeight: 8)]));
  }
}

class SensorCard extends StatelessWidget {
  final String title; final String value; final IconData icon; final Color color;
  const SensorCard({super.key, required this.title, required this.value, required this.icon, required this.color});
  @override Widget build(BuildContext context) {
    return Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)]), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, color: color, size: 30), const SizedBox(height: 10), Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text(title, style: const TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold))]));
  }
}

class ControlCard extends StatelessWidget {
  final String title; final String currentValue; final String btn1; final String btn2; final Function(String) onPressed; final bool isDisabled; final IconData icon; final Color titleColor; final Color color1; final Color color2; final String? caption;
  const ControlCard({super.key, required this.title, required this.currentValue, required this.btn1, required this.btn2, required this.onPressed, this.isDisabled = false, required this.icon, required this.titleColor, required this.color1, required this.color2, this.caption});
  @override Widget build(BuildContext context) {
    return Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]), child: Column(children: [Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: titleColor, size: 20), const SizedBox(width: 8), Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: titleColor, fontSize: 13, letterSpacing: 1))]), const SizedBox(height: 16), Row(children: [Expanded(child: _buildToggleButton(btn1, currentValue == btn1, color1, true)), Expanded(child: _buildToggleButton(btn2, currentValue == btn2, color2, false))]), if(caption != null) ...[const SizedBox(height: 12), Text(caption!, style: const TextStyle(color: Colors.grey, fontSize: 11, fontStyle: FontStyle.italic))]]));
  }
  Widget _buildToggleButton(String text, bool isSelected, Color activeColor, bool isLeft) {
    return Opacity(opacity: isDisabled ? 0.4 : 1.0, child: InkWell(onTap: isDisabled ? null : () => onPressed(text), child: Container(padding: const EdgeInsets.symmetric(vertical: 12), decoration: BoxDecoration(color: isSelected ? activeColor : Colors.transparent, border: Border.all(color: activeColor, width: 1.5), borderRadius: BorderRadius.horizontal(left: isLeft ? const Radius.circular(8) : Radius.zero, right: !isLeft ? const Radius.circular(8) : Radius.zero)), alignment: Alignment.center, child: Text(text, style: TextStyle(color: isSelected ? Colors.white : activeColor, fontWeight: FontWeight.bold, fontSize: 13)))));
  }
}