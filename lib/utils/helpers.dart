
const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
];

String fmtDate(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')} ${_months[d.month - 1]} ${d.year}';

String groupDigits(int v) {
  final s = v.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  return buf.toString();
}

String money(num v) => 'Rs ${groupDigits(v.round())}';

String? requiredField(String? v) =>
    (v ?? '').trim().isEmpty ? 'This field is required' : null;

String? positiveNumber(String? v) {
  final n = double.tryParse((v ?? '').trim());
  return (n == null || n <= 0) ? 'Enter a number greater than 0' : null;
}


final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
