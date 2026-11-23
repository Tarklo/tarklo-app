import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class CountryCodeDropdown extends StatefulWidget {
  final String selectedCountryCode;
  final ValueChanged<String?> onChanged;
  final bool enabled;

  const CountryCodeDropdown({
    super.key,
    required this.selectedCountryCode,
    required this.onChanged,
    required this.enabled,
  });

  @override
  State<CountryCodeDropdown> createState() => _CountryCodeDropdownState();
}

class _CountryCodeDropdownState extends State<CountryCodeDropdown> {
  late final ValueNotifier<String?> _selected;
  final TextEditingController _searchController = TextEditingController();

  final List<({String emoji, String code, String countryName})> _countryCodes = [
    (emoji: '🇮🇳', code: '+91', countryName: 'India'),
    (emoji: '🇺🇸', code: '+1', countryName: 'United States'),
    (emoji: '🇬🇧', code: '+44', countryName: 'United Kingdom'),
    (emoji: '🇦🇺', code: '+61', countryName: 'Australia'),
  ];

  @override
  void initState() {
    super.initState();
    _selected = ValueNotifier(widget.selectedCountryCode);
  }

  @override
  void didUpdateWidget(CountryCodeDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedCountryCode != widget.selectedCountryCode) {
      _selected.value = widget.selectedCountryCode;
    }
  }

  @override
  void dispose() {
    _selected.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<String>(
        isDense: true,
        selectedItemBuilder: (BuildContext context) {
          return _countryCodes.map<Widget>((({String emoji, String code, String countryName}) country) {
            return Container(
              alignment: Alignment.center,
              width: 80,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomLeft: Radius.circular(10),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(country.emoji),
                  const SizedBox(width: 8),
                  Text(country.code),
                ],
              ),
            );
          }).toList();
        },
        items: _countryCodes.map<DropdownItem<String>>((({String emoji, String code, String countryName}) country) {
          return DropdownItem<String>(
            value: country.code,
            height: 70,
            child: Row(
              children: [
                Text(country.emoji, style: GoogleFonts.bricolageGrotesque(fontSize: 30)),
                const SizedBox(width: 8),
                Text(country.code, style: GoogleFonts.bricolageGrotesque(fontSize: 22)),
                const SizedBox(width: 8),
                Text('(${country.countryName})', style: GoogleFonts.bricolageGrotesque(fontSize: 22)),
              ],
            ),
          );
        }).toList(),
        valueListenable: _selected,
        onChanged: widget.enabled
            ? (value) {
                _selected.value = value;
                widget.onChanged(value);
              }
            : null,
        buttonStyleData: const ButtonStyleData(
          height: 50,
          width: 80,
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
          ),
        ),
        dropdownStyleData: DropdownStyleData(
          maxHeight: 400,
          width: 400,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
          ),
          offset: const Offset(-20, 0),
          scrollbarTheme: ScrollbarThemeData(
            radius: const Radius.circular(40),
            thickness: WidgetStateProperty.all(6),
            thumbVisibility: WidgetStateProperty.all(true),
          ),
        ),
        iconStyleData: const IconStyleData(icon: Icon(null), iconSize: 0),
        dropdownSearchData: DropdownSearchData(
          searchController: _searchController,
          searchBarWidgetHeight: 50,
          searchBarWidget: Container(
            padding: const EdgeInsets.all(10),
            child: TextFormField(
              controller: _searchController,
              style: GoogleFonts.lexend(
                fontSize: 16,
              ),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                hintText: 'Search for a country...',
                hintStyle: const TextStyle(fontSize: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          searchMatchFn: (item, searchValue) {
            final country = _countryCodes.where(
              (({String emoji, String code, String countryName}) country) =>
                  country.code == item.value! &&
                  country.countryName.toLowerCase().contains(searchValue.toLowerCase()),
            );
            return country.isNotEmpty;
          },
        ),
      ),
    );
  }
}
