import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class SearchDropdown extends StatefulWidget {
  const SearchDropdown({
    super.key,
    required this.items,
    this.selectedValue,
    this.onChanged,
    this.backgroundColor = Colors.white,
    this.searchEnabled = true,
  });

  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String?>? onChanged;
  final Color backgroundColor;
  final bool searchEnabled;

  @override
  State<SearchDropdown> createState() => _SearchDropdownState();
}

class _SearchDropdownState extends State<SearchDropdown> {
  late final ValueNotifier<String?> selectedValueNotifier;
  late final ValueNotifier<Object?> openDropdownListenable;
  final searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    selectedValueNotifier = ValueNotifier(widget.selectedValue ?? widget.items.first);
    openDropdownListenable = ValueNotifier(null);
  }

  @override
  void didUpdateWidget(SearchDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedValue != oldWidget.selectedValue) {
      selectedValueNotifier.value = widget.selectedValue ?? widget.items.first;
    }
  }

  @override
  void dispose() {
    selectedValueNotifier.dispose();
    openDropdownListenable.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<String>(
        customButton: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          elevation: 2,
          child: InkWell(
            onTap: () {
              openDropdownListenable.value = Object();
            },
            borderRadius: BorderRadius.circular(24),
            child: Ink(
              height: 50,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(24)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Center(
                  child: ValueListenableBuilder<String?>(
                    valueListenable: selectedValueNotifier,
                    builder: (context, selectedValue, _) {
                      return Text(
                        selectedValue ?? widget.items.first,
                        style: GoogleFonts.lexend(fontSize: 18, color: Tk.ink),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
        isExpanded: true,
        items: widget.items
            .map(
              (String item) => DropdownItem<String>(
                value: item,
                height: 70,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Text(
                    item,
                    style: GoogleFonts.lexend(fontSize: 21, color: Tk.ink),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            )
            .toList(),
        dropdownSearchData: widget.searchEnabled
            ? DropdownSearchData(
                searchController: searchController,
                searchBarWidgetHeight: 50,
                searchBarWidget: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  height: 50,
                  padding: const EdgeInsets.all(12),
                  child: TextFormField(
                    expands: true,
                    maxLines: null,
                    controller: searchController,
                    style: GoogleFonts.lexend(fontSize: 18, color: Tk.ink),
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      hintText: 'Search for an item...',
                      hintStyle: GoogleFonts.lexend(fontSize: 18, color: Tk.inkMuted),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                ),
                searchMatchFn: (item, searchValue) {
                  return item.value.toString().toLowerCase().contains(searchValue.toLowerCase());
                },
              )
            : null,
        valueListenable: selectedValueNotifier,
        openDropdownListenable: openDropdownListenable,
        onChanged: (value) {
          selectedValueNotifier.value = value;
          widget.onChanged?.call(value);
        },
        buttonStyleData: ButtonStyleData(
          height: 50,
          width: 160,
          padding: const EdgeInsets.only(left: 14, right: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Tk.rule),
            color: Tk.danger,
          ),
          elevation: 2,
        ),
        iconStyleData: const IconStyleData(
          icon: Icon(LucideIcons.chevronRight),
          iconSize: 14,
          iconEnabledColor: Tk.marigold,
          iconDisabledColor: Tk.inkMuted,
        ),
        dropdownStyleData: DropdownStyleData(
          maxHeight: 500,
          width: 300,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(35), color: Colors.white),
          scrollbarTheme: ScrollbarThemeData(
            radius: const Radius.circular(40),
            thickness: WidgetStateProperty.all(6),
            thumbVisibility: WidgetStateProperty.all(true),
          ),
        ),
        menuItemStyleData: const MenuItemStyleData(padding: EdgeInsets.only(left: 14, right: 14)),
      ),
    );
  }
}
