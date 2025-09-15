import 'package:flutter/material.dart';

class PaginatedDataTable extends StatelessWidget {
  final Widget? header;
  final List<DataColumn> columns;
  final DataTableSource source;
  final int rowsPerPage;
  final bool showCheckboxColumn;
  
  const PaginatedDataTable({
    super.key,
    this.header,
    required this.columns,
    required this.source,
    this.rowsPerPage = 10,
    this.showCheckboxColumn = true,
  });
  
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: PaginatedDataTable2(
        header: header,
        columns: columns,
        source: source,
        rowsPerPage: rowsPerPage,
        showCheckboxColumn: showCheckboxColumn,
        columnSpacing: 12,
        horizontalMargin: 12,
        minWidth: 600,
      ),
    );
  }
}

// Custom PaginatedDataTable2 to handle responsive design
class PaginatedDataTable2 extends StatefulWidget {
  final Widget? header;
  final List<DataColumn> columns;
  final DataTableSource source;
  final int rowsPerPage;
  final bool showCheckboxColumn;
  final double columnSpacing;
  final double horizontalMargin;
  final double minWidth;
  
  const PaginatedDataTable2({
    super.key,
    this.header,
    required this.columns,
    required this.source,
    this.rowsPerPage = 10,
    this.showCheckboxColumn = true,
    this.columnSpacing = 56.0,
    this.horizontalMargin = 24.0,
    this.minWidth = 0,
  });
  
  @override
  State<PaginatedDataTable2> createState() => _PaginatedDataTable2State();
}

class _PaginatedDataTable2State extends State<PaginatedDataTable2> {
  int _currentPage = 0;
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.header != null)
          Padding(
            padding: EdgeInsets.all(widget.horizontalMargin),
            child: widget.header,
          ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: widget.minWidth),
            child: DataTable(
              columns: widget.columns,
              rows: _buildRows(),
              showCheckboxColumn: widget.showCheckboxColumn,
              columnSpacing: widget.columnSpacing,
              horizontalMargin: widget.horizontalMargin,
            ),
          ),
        ),
        _buildPaginationControls(),
      ],
    );
  }
  
  List<DataRow> _buildRows() {
    final startIndex = _currentPage * widget.rowsPerPage;
    final endIndex = (startIndex + widget.rowsPerPage).clamp(0, widget.source.rowCount);
    
    final rows = <DataRow>[];
    for (int i = startIndex; i < endIndex; i++) {
      final row = widget.source.getRow(i);
      if (row != null) {
        rows.add(row);
      }
    }
    
    return rows;
  }
  
  Widget _buildPaginationControls() {
    final totalPages = (widget.source.rowCount / widget.rowsPerPage).ceil();
    
    return Padding(
      padding: EdgeInsets.all(widget.horizontalMargin),
      child: Row(
        children: [
          Text(
            'Rows per page: ${widget.rowsPerPage}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const Spacer(),
          Text(
            '${_currentPage * widget.rowsPerPage + 1}-${((_currentPage + 1) * widget.rowsPerPage).clamp(0, widget.source.rowCount)} of ${widget.source.rowCount}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          IconButton(
            onPressed: _currentPage > 0 ? () => setState(() => _currentPage--) : null,
            icon: const Icon(Icons.chevron_left),
          ),
          IconButton(
            onPressed: _currentPage < totalPages - 1 ? () => setState(() => _currentPage++) : null,
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}
