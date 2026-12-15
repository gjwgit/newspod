/// A field to find things to add, and the things found.
//
// Time-stamp: <>
//
/// Copyright (C) 2026, Togaware Pty Ltd
///
/// Licensed under the GNU General Public License, Version 3 (the "License").
///
/// License: https://opensource.org/license/gpl-3-0.
//
// This program is free software: you can redistribute it and/or modify it under
// the terms of the GNU General Public License as published by the Free Software
// Foundation, either version 3 of the License, or (at your option) any later
// version.
//
// This program is distributed in the hope that it will be useful, but WITHOUT
// ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
// FOR A PARTICULAR PURPOSE.  See the GNU General Public License for more
// details.
//
// You should have received a copy of the GNU General Public License along with
// this program.  If not, see <https://opensource.org/license/gpl-3-0>.
///
/// Authors: Graham Williams

library;

import 'package:markdown_tooltip/markdown_tooltip.dart';
import 'package:material_ui/material_ui.dart';

import 'package:newspod/services/fetch_feed.dart';

/// What to search for, a Find button, and a tile for each thing found, to
/// add it. What is wrong shows under the field until it is edited. Feeds,
/// stocks and places are each found this way.

class FindField<T> extends StatefulWidget {
  const FindField({
    super.key,
    required this.find,
    required this.label,
    required this.hint,
    required this.empty,
    required this.tooltip,
    required this.added,
    required this.tileOf,
  });

  /// How the things are found from the text, throwing when none are.

  final Future<List<T>> Function(String text) find;

  /// The field's label, like Find feeds.

  final String label;

  /// Examples of what to search for.

  final String hint;

  /// What to say when Find is tapped with the field empty.

  final String empty;

  /// The Find button's tooltip, in Markdown.

  final String tooltip;

  /// The list the things found are added to, which the tiles follow.

  final Listenable added;

  /// The tile for a thing found, with its key.

  final Widget Function(T found) tileOf;

  @override
  State<FindField<T>> createState() => _FindFieldState<T>();
}

class _FindFieldState<T> extends State<FindField<T>> {
  final _controller = TextEditingController();
  List<T> _found = const [];
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _find() async {
    final text = _controller.text.trim();

    if (text.isEmpty) return setState(() => _error = widget.empty);

    setState(() => _busy = true);

    try {
      _found = await widget.find(text);
    } catch (e) {
      _found = const [];
      _error = feedError(e);
    }

    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                enabled: !_busy,
                decoration: InputDecoration(
                  labelText: widget.label,
                  hintText: widget.hint,
                  errorText: _error,
                  errorMaxLines: 3,
                ),
                onChanged: (_) => setState(() => _error = null),
                onSubmitted: (_) => _find(),
              ),
            ),
            const SizedBox(width: 12),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: MarkdownTooltip(
                message: widget.tooltip,
                child: FilledButton(
                  onPressed: _busy ? null : _find,
                  child: _busy
                      ? const SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Find'),
                ),
              ),
            ),
          ],
        ),

        // 20261103 gjw The tiles show which are already added, so they
        // follow the list they are added to, as Undo on a removal changes it.
        ListenableBuilder(
          listenable: widget.added,
          builder: (context, _) => Column(
            children: [
              for (final found in _found) widget.tileOf(found),
              if (_found.isNotEmpty) const Divider(),
            ],
          ),
        ),
      ],
    );
  }
}
