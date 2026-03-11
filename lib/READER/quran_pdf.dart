import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pro/utils/text.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class QuranPdf extends StatefulWidget {
  final String pdfUrl;
  const QuranPdf({super.key, required this.pdfUrl});

  @override
  State<QuranPdf> createState() => _QuranPdfState();
}

class _QuranPdfState extends State<QuranPdf> {
  late PdfViewerController _pdfViewerController;
  TextEditingController pageController = TextEditingController();
  int currentPage = 1;
  int totalPage = 1;

  // List to store page thumbnails
  List<Widget> pageThumbnails = [];
  bool thumbnailsLoading = true;

  @override
  void initState() {
    super.initState();
    _pdfViewerController = PdfViewerController();
    pageController.text = '1';
  }

  @override
  void dispose() {
    _pdfViewerController.dispose();
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 50,
        leadingWidth: 80,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: CircleAvatar(
            backgroundColor: Theme.of(context).cardColor,
            child: Icon(
              Icons.close,
              size: 28,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              height: 50,
              padding: EdgeInsets.only(left: 8, right: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    // onTap: () => showModalBottomSheet(
                    //   isScrollControlled: true,
                    //   context: context,
                    //   builder: (context) => Translations(indexSelected: 0),
                    // ),
                    child: Icon(
                      CupertinoIcons.list_bullet,
                      size: 28,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: 24),
                  GestureDetector(
                    // onTap: () => showModalBottomSheet(
                    //   isScrollControlled: true,
                    //   context: context,
                    //   builder: (context) => Translations(indexSelected: 1),
                    // ),
                    child: Icon(
                      CupertinoIcons.bookmark,
                      size: 28,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 50),
              width: double.infinity,
              color: Theme.of(context).cardColor,
              child: Column(
                children: [
                  // PDF Viewer
                  Directionality(
                    textDirection: TextDirection.rtl,

                    child: Expanded(
                      child: ScrollConfiguration(
                        behavior: ScrollConfiguration.of(
                          context,
                        ).copyWith(scrollbars: false),
                        child: SfPdfViewer.network(
                          widget.pdfUrl,
                          controller: _pdfViewerController,
                          enableDoubleTapZooming: true,
                          pageLayoutMode: PdfPageLayoutMode.single,
                          scrollDirection: PdfScrollDirection.horizontal,
                          canShowScrollHead: false,
                          canShowScrollStatus: false,
                          canShowPageLoadingIndicator: false,
                          onPageChanged: (details) {
                            setState(() {
                              currentPage = details.newPageNumber;
                              pageController.text = currentPage.toString();
                            });
                          },
                          onDocumentLoaded: (details) {
                            setState(() {
                              totalPage = details.document.pages.count;
                            });
                          },
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Page number / jump
                  Container(
                    width: 80,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Theme.of(context).dividerColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        '$currentPage/$totalPage',
                        style: NormalText(
                          context,
                        ).copyWith(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Horizontal page indicators with thumbnails
                  Container(
                    color: Theme.of(context).cardColor,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    height: 60,
                    child:
                        //  thumbnailsLoading
                        // ? Center(child: CircularProgressIndicator())
                        Directionality(
                          textDirection: TextDirection.rtl,
                          child: ListView.builder(
                            itemCount: totalPage,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final isActive = (index + 1) == currentPage;
                              return GestureDetector(
                                onTap: () =>
                                    _pdfViewerController.jumpToPage(index + 1),
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 2,
                                  ),
                                  width: w / 20,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      width: isActive ? 2.5 : 0.5,
                                      color: isActive
                                          ? Colors.blue
                                          : Colors.grey,
                                    ),
                                  ),
                                  child:
                                      pageThumbnails.isNotEmpty &&
                                          index < pageThumbnails.length
                                      ? pageThumbnails[index]
                                      : Container(color: Colors.white),
                                ),
                              );
                            },
                          ),
                        ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
