import 'package:flutter/material.dart';

class Details {
  final _valueTextField;
  final bool _remote;
  final bool _flutter;
  final bool _android;
  final bool _ios;
  final RangeValues _rangeValues;

  Details(this._valueTextField, this._remote, this._flutter, this._android, this._ios, this._rangeValues);

  RangeValues get rangeValues => _rangeValues;

  bool get ios => _ios;

  bool get android => _android;

  bool get flutter => _flutter;

  bool get remote => _remote;

  dynamic get valueTextField => _valueTextField;
}