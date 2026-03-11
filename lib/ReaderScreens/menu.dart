// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//  import 'package:pro/utils/text.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
// import 'package:http/http.dart';

// class Menu extends StatefulWidget {
//   final PdfViewerController controller;
//   final String pdfUrl;

//   const Menu({super.key, required this.controller, required this.pdfUrl});

//   @override
//   State<Menu> createState() => _MenuState();
// }

// class _MenuState extends State<Menu> {
//    int totalPages = 0;
//   bool loading = true;

//   @override
//   void initState() {
//     super.initState();
//     loadPdf();
//   }

//   Future<void> loadPdf() async {
//     final response = await get(Uri.parse(widget.pdfUrl));
//     if (response.statusCode == 200) {
//        totalPages = pdfDoc.pagesCount;
//     }
//     setState(() => loading = false);
//   }

//   Future<MemoryImage> buildThumbnail(int pageNumber) async {
//     final page = await pdfDoc.getPage(pageNumber);
//     final image = await page.render(
//       width: page.width / 3,
//       height: page.height / 3,
//      );
//     await page.close();
//     return MemoryImage(image!.bytes);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         automaticallyImplyLeading: false,
//         leadingWidth: 90,
//         leading: Row(
//           children: [
//             const SizedBox(width: 10),
//             Container(
//               decoration: BoxDecoration(
//                 color: Colors.white30,
//                 borderRadius: BorderRadius.circular(4),
//               ),
//               padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
//               child: const Icon(
//                 CupertinoIcons.square_grid_3x2,
//                 size: 16,
//                 color: Colors.white,
//               ),
//             ),
//             Container(
//               decoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
//               padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
//               child: const Icon(
//                 CupertinoIcons.list_bullet,
//                 size: 16,
//                 color: Colors.white,
//               ),
//             ),
//             Container(
//               decoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
//               padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
//               child: const Icon(
//                 CupertinoIcons.bookmark,
//                 size: 16,
//                 color: Colors.white,
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           GestureDetector(
//             onTap: () => Navigator.pop(context),
//             child: Text(
//               'Resume',
//               style: NormalText(
//                 context,
//               ).copyWith(color: Theme.of(context).colorScheme.primary),
//             ),
//           ),
//           const SizedBox(width: 10),
//         ],
//       ),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 10),
//               child: GridView.builder(
//                 itemCount: totalPages,
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 3,
//                   mainAxisExtent: 110,
//                   mainAxisSpacing: 10,
//                   crossAxisSpacing: 14,
//                 ),
//                 itemBuilder: (context, index) {
//                   final pageNo = index + 1;

//                   return GestureDetector(
//                     onTap: () {
//                       widget.controller.jumpToPage(pageNo);
//                       Navigator.pop(context);
//                     },
//                     child: FutureBuilder<MemoryImage>(
//                       future: buildThumbnail(pageNo),
//                       builder: (context, snapshot) {
//                         if (snapshot.connectionState ==
//                             ConnectionState.waiting) {
//                           return Container(
//                             decoration: BoxDecoration(
//                               color: Colors.white12,
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: const Center(
//                               child: SizedBox(
//                                 width: 20,
//                                 height: 20,
//                                 child: CircularProgressIndicator(
//                                   strokeWidth: 1.5,
//                                 ),
//                               ),
//                             ),
//                           );
//                         }

//                         if (!snapshot.hasData) {
//                           return Container(
//                             decoration: BoxDecoration(
//                               color: Colors.red.shade300,
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: const Center(child: Icon(Icons.error)),
//                           );
//                         }

//                         return Container(
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(8),
//                             image: DecorationImage(
//                               image: snapshot.data!,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   );
//                 },
//               ),
//             ),
//     );
//   }
// }
