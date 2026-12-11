import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class Disclamerpage extends StatefulWidget {
  const Disclamerpage({super.key});

  @override
  State<Disclamerpage> createState() => _DisclamerpageState();
}

class _DisclamerpageState extends State<Disclamerpage> {
  final String disclaimerHtml = '''
<ul>
  <li>
    <b>BMI</b> is calculated using height and weight based on WHO standards.<br/>
    Source: World Health Organization (WHO)<br/>
    <a href="https://www.who.int/data/gho/data/themes/theme-details/GHO/body-mass-index-(bmi)">
      https://www.who.int/data/gho/data/themes/theme-details/GHO/body-mass-index-(bmi)
    </a>
  </li>
</ul>

<ul>
  <li>
    Body fat percentage, muscle mass, bone mass and ranges are based on generalized population reference data.<br/>
    Sources:
    <ul>
      <li>
        National Institutes of Health (NIH)<br/>
        <a href="https://www.ncbi.nlm.nih.gov">
          https://www.ncbi.nlm.nih.gov
        </a>
      </li>
      <li>
        Mayo Clinic<br/>
        <a href="https://www.mayoclinic.org">
          https://www.mayoclinic.org
        </a>
      </li>
    </ul>
  </li>
</ul>

<p>
  <b>Overall Body Health score</b> is a wellness indicator derived from multiple body metrics for progress tracking purposes only.
</p>


<p>
  <b>Disclaimer:</b>
  This app is intended for general wellness and informational purposes only.<br/>
  It does not provide medical advice, diagnosis, or treatment.<br/>
  Always consult a qualified healthcare professional for medical concerns.
</p>

<p>
<b>All values shown are estimates based on user-provided data and generalized reference standards.</b>
</p>
''';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: ScreenUtilInit(
        designSize: Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder:
            (_, screenContext) => Scaffold(
              backgroundColor: Color(0xFFF2FFFD),
              appBar: AppBar(
                scrolledUnderElevation: 0,
                backgroundColor: Colors.white,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                title: Text(
                  'Data Sources & Disclaimer',
                  style: GoogleFonts.raleway(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                centerTitle: true,
              ),
              body: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "How are these values calculated?",
                      style: GoogleFonts.raleway(
                        color: Colors.black,
                        fontSize: 25.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ).marginOnly(left: 12.w),
                    Html(
                      data: disclaimerHtml,
                      style: {
                        "body": Style(
                          margin: Margins.zero,
                          padding: HtmlPaddings.zero,
                          fontSize: FontSize(16),
                          lineHeight: LineHeight.number(1.4),
                        ),
                        "ul": Style(
                          padding: HtmlPaddings.zero,
                          margin: Margins.zero,
                          listStylePosition: ListStylePosition.inside,
                        ),
                        "li": Style(
                          margin: Margins.zero,
                          padding: HtmlPaddings.zero,
                        ),
                        "a": Style(
                          color: Colors.blue,
                          textDecoration: TextDecoration.underline,
                        ),
                      },

                      // ðŸ‘‡ THIS MAKES LINKS CLICKABLE
                      onLinkTap: (url, attributes, element) async {
                        if (url == null) return;

                        final uri = Uri.parse(url);
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(
                            uri,
                            mode: LaunchMode.externalApplication,
                          );
                        }
                      },
                    )
                        .marginSymmetric(horizontal: 12)
                    ,
                  ],
                ),
              ),
            ),
      ),
    );
  }
}
