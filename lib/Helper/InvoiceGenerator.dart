import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_file_plus/open_file_plus.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/widgets.dart';
import 'package:printing/printing.dart';
import 'package:tipsu_user_app/Helper/location_helper.dart';
import 'package:tuple/tuple.dart';

import '../Domain/model/order_details_entity.dart';
import 'MathHelper.dart';


class InvoiceGenerator{
  String locality="";
  String subLocality="";

  Future<pw.Document> generatePDF(BuildContext context,OrderDetailsEntity entity) async {
    // Create a PDF document
    final pdf = pw.Document();

    final font = await PdfGoogleFonts.nunitoExtraLight();

      LatLng latLng=LatLng( double.parse(entity.orderdetails ![0].lat.toString()),
          double.parse(entity.orderdetails![0].long.toString())
      );
      print(double.parse(entity.orderdetails![0].lat.toString()));
      Tuple2 t2=await LocationHelper().getAddress(latLng);
      locality=t2.item1[0].toString();
      subLocality=t2.item2[0].toString()+","+t2.item2[1].toString();

    String addOns="";
    double total=double.parse(entity.orderdetails![0].amountaftercomm.toString())+
        double.parse(entity.orderdetails![0].gsttotal.toString())+
        double.parse(entity.orderdetails![0].packingcharge.toString())+
        double.parse(entity.orderdetails![0].deliverycharge.toString())
    ;
    if(entity.addons!.length!=0){
      entity.addons!.forEach((element) {
        addOns=addOns+"${element.title.toString()},";
      });
    }

    // Add pages to the document

      pdf.addPage(
        pw.MultiPage(
          build: (pw.Context context) {
            // Add content to the page
            return [pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Invoice Header
                pw.Text('Tispu Order : Summary & Receipt', style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 20),

                // Customer Information
                pw.Text('Customer Information:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 10),
                pw.Padding(
                  padding: pw.EdgeInsets.only(top: 2,bottom: 2),
                  child: pw.Row(
                      children: [
                        pw.Expanded(
                            flex:1,
                            child: pw.Text('Order Id:')
                        ),
                        pw.Expanded(
                            flex:2,
                            child: pw.Text(entity.orderdetails![0].referenceid.toString())
                        )
                      ]
                  )
                ),
                pw.Padding(
                    padding: pw.EdgeInsets.only(top: 2,bottom: 2),
                    child: pw.Row(
                        children: [
                          pw.Expanded(
                              flex:1,
                              child: pw.Text('Order Date:')
                          ),
                          pw.Expanded(
                              flex:2,
                              child: pw.Text(entity.orderdetails![0].orderdate.toString())
                          )
                        ]
                    )
                ),
                pw.Padding(
                    padding: pw.EdgeInsets.only(top: 2,bottom: 2),
                    child: pw.Row(
                        children: [
                          pw.Expanded(
                              flex:1,
                              child: pw.Text('Order Type:')
                          ),
                          pw.Expanded(
                              flex:2,
                              child: pw.Text(entity.orderdetails![0].paymenttype.toString())
                          )
                        ]
                    )
                ),
                pw.Padding(
                    padding: pw.EdgeInsets.only(top: 2,bottom: 2),
                    child: pw.Row(
                        children: [
                          pw.Expanded(
                              flex:1,
                              child: pw.Text('Customer Name:')
                          ),
                          pw.Expanded(
                              flex:2,
                              child: pw.Text(entity.orderdetails![0].name.toString())
                          )
                        ]
                    )
                ),
                pw.Padding(
                    padding: pw.EdgeInsets.only(top: 3,bottom: 3),
                    child: pw.Row(
                        children: [
                          pw.Expanded(
                              flex:1,
                              child: pw.Text('Customer Address:')
                          ),
                          pw.Expanded(
                              flex:2,
                              child: pw.Text(entity.orderdetails![0].streetAddress1.toString()+","+
                                  entity.orderdetails![0].streetAddress2.toString()+","+
                                  entity.orderdetails![0].pincode.toString()+","+
                                  entity.orderdetails![0].contactno.toString()+","+
                                  locality+","+subLocality.toString()
                              )
                          )
                        ]
                    )
                ),
                pw.Padding(
                    padding: pw.EdgeInsets.only(top: 3,bottom: 3),
                    child: pw.Row(
                        children: [
                          pw.Expanded(
                              flex:1,
                              child: pw.Text('Customer Contact No:')
                          ),
                          pw.Expanded(
                              flex:2,
                              child: pw.Text(
                                  entity.orderdetails![0].contactno.toString()
                              )
                          )
                        ]
                    )
                ),
                pw.Padding(
                    padding: pw.EdgeInsets.only(top: 2,bottom: 2),
                    child: pw.Row(
                        children: [
                          pw.Expanded(
                              flex:1,
                              child: pw.Text('Restaurant Name:')
                          ),
                          pw.Expanded(
                              flex:2,
                              child: pw.Text(entity.resataurantdetails![0].restaurantname.toString())
                          )
                        ]
                    )
                ),
                pw.Padding(
                    padding: pw.EdgeInsets.only(top: 3,bottom: 3),
                    child: pw.Row(
                        children: [
                          pw.Expanded(
                              flex:1,
                              child: pw.Text('Customer Address:')
                          ),
                          pw.Expanded(
                              flex:2,
                              child: pw.Text(entity.resataurantdetails![0].city.toString()+ ","+
                                  entity.resataurantdetails![0].districtname.toString()
                              )
                          )
                        ]
                    )
                ),
                // pw.Padding(
                //     padding: pw.EdgeInsets.only(top: 2,bottom: 2),
                //     child: pw.Row(
                //         children: [
                //           pw.Expanded(
                //               flex:1,
                //               child: pw.Text('Delivery Partner  Name:')
                //           ),
                //           pw.Expanded(
                //               flex:2,
                //               child: pw.Text(entity.orderdetails![0].restaurantname.toString())
                //           )
                //         ]
                //     )
                // ),
                pw.SizedBox(height: 20),



                // Order Details
                pw.Text('Order Details:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 10),
                pw.TableHelper.fromTextArray(
                  headers: ['Item', 'Quantity', 'Price', 'Total'],
                  data: entity.foodlist!.map((e) {
                    double qty=double.parse(e.qty.toString());
                    double price=double.parse(e.price.toString());
                    double total=qty*price;
                    return[
                      e.foodname.toString(),
                      e.qty.toString(),
                      e.price.toString(),
                      total.toString()
                    ];
                  }).toList()
                  // data: [
                  //   ['Item 1', '2', '\$20.00', '\$40.00'],
                  //   ['Item 2', '3', '\$15.00', '\$45.00'],
                  // ],
                ),
                pw.SizedBox(height: 8),
                pw.Text('Add ons: '+addOns.toString()),
                pw.SizedBox(height: 20),

                // Order Items
                // Order Summary
                pw.Text('Order Summary:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 10),
                pw.Padding(
                    padding: pw.EdgeInsets.only(top: 2,bottom: 2),
                    child: pw.Row(
                        children: [
                          pw.Expanded(
                              flex:1,
                              child: pw.Text('Gst:')
                          ),
                          pw.Expanded(
                              flex:2,
                              child: pw.Text(MathHelper().getDecimal(entity.orderdetails![0].gsttotal.toString()))
                          )
                        ]
                    )
                ),
                pw.Padding(
                    padding: pw.EdgeInsets.only(top: 2,bottom: 2),
                    child: pw.Row(
                        children: [
                          pw.Expanded(
                              flex:1,
                              child: pw.Text('Delivery Charge:')
                          ),
                          pw.Expanded(
                              flex:2,
                              child: pw.Text(entity.orderdetails![0].deliverycharge.toString())
                          )
                        ]
                    )
                ),
                pw.Padding(
                    padding: pw.EdgeInsets.only(top: 2,bottom: 2),
                    child: pw.Row(
                        children: [
                          pw.Expanded(
                              flex:1,
                              child: pw.Text('Packing Charge:')
                          ),
                          pw.Expanded(
                              flex:2,
                              child: pw.Text(entity.orderdetails![0].packingcharge.toString())
                          )
                        ]
                    )
                ),
                pw.Padding(
                    padding: pw.EdgeInsets.only(top: 2,bottom: 2),
                    child: pw.Row(
                        children: [
                          pw.Expanded(
                              flex:1,
                              child: pw.Text('Total:')
                          ),
                          pw.Expanded(
                              flex:2,
                              child: pw.Text(entity.orderdetails![0].amountaftercomm.toString())
                          )
                        ]
                    )
                ),
                pw.Padding(
                    padding: pw.EdgeInsets.only(top: 2,bottom: 2),
                    child: pw.Row(
                        children: [
                          pw.Expanded(
                              flex:1,
                              child: pw.Text('Grand Total:')
                          ),
                          pw.Expanded(
                              flex:2,
                              child: pw.Text(MathHelper().getDecimal(total.toString()))
                          )
                        ]
                    )
                ),
                pw.SizedBox(height: 20),
              ],
            )];
          },
        ),
      );

    print("genrated");
    return pdf;
  }

  Future<File> saveDocument({
    required String name,
    required Document pdf,
  }) async {
    final bytes = await pdf.save();

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$name');

    await file.writeAsBytes(bytes);
    print("saved"+file.path.toString());
    return file;
  }

   Future openFile(File file) async {
    final url = file.path;
    await OpenFile.open(url);
    print("opened"+url.toString());
  }
}