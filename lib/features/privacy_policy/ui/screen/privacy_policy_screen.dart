import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/custom_app_bar.dart';
import 'package:badry_flutter_app/features/privacy_policy/ui/widgets/last_updated_widget.dart';
import 'package:badry_flutter_app/features/privacy_policy/ui/widgets/policy_section_widget.dart';
import 'package:badry_flutter_app/features/privacy_policy/ui/widgets/privacy_header_widget.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, backgroundColor: ColorsManager.amber),
      body: const PrivacyPolicyContent(),
    );
  }
}

class PrivacyPolicyContent extends StatelessWidget {
  const PrivacyPolicyContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[50],
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PrivacyHeaderWidget(),
            verticalSpace(24),
            PolicySectionWidget(
              title: 'أولاً: نظرة عامة',
              content:
                  'تطبيق "بدري" يهدف إلى ربط المستخدمين مع سائقين قيادة معتمدين وسائقين محترفين عبر منصة رقمية آمنة وسهلة الاستخدام، تشمل مزايا متعددة مثل:\n\n'
                  '• التسجيل متدرب، سائق، أو عميل.\n\n'
                  '• الحجز وإدارة المواعيد.\n\n'
                  '• نظام تقييم تفاعلي.\n\n'
                  '• متابعة المدفوعات والعمولات من خلال واجهة ذكية وآمنة.',
            ),
            _buildDivider(),
            PolicySectionWidget(
              title: 'ثانيًا: جمع المعلومات',
              content:
                  'عند استخدامك لتطبيق "بدري"، نقوم بجمع بعض المعلومات الضرورية لتقديم خدماتنا، مثل:\n\n'
                  '• الاسم ورقم الجوال.\n\n'
                  '• المدينة والحي.\n\n'
                  '• الموقع الجغرافي (عند تفعيل الخدمة).\n\n'
                  '• المستندات الرسمية (للمدربين والسائقين).\n\n'
                  '• بيانات الدفع الإلكتروني.\n\n'
                  'يتم تخزين المواقع في Firebase Realtime Database وفق النموذج:\n'
                  'locations/user_1: { latitude: xx.xx, longitude: yy.yy }',
            ),
            _buildDivider(),
            PolicySectionWidget(
              title: 'ثالثًا: استخدام المعلومات',
              content: 'يتم استخدام بياناتك من أجل:\n\n'
                  '• تقديم الخدمة المطلوبة (توصيل أو تدريب قيادة).\n\n'
                  '• تسهيل عملية البحث عن أقرب سائق.\n\n'
                  '• إرسال إشعارات فورية حول الطلبات، الدفعات، والمواعيد.\n\n'
                  '• تحسين جودة الخدمة عبر التقييمات والتحليلات.',
            ),
            _buildDivider(),
            PolicySectionWidget(
              title: 'رابعًا: مشاركة البيانات',
              content:
                  'نؤكد أننا لا نقوم ببيع أو تأجير بيانات المستخدمين لأي جهة خارجية. ومع ذلك، قد نشارك بعض البيانات مع:\n\n'
                  '• الجهات الحكومية المختصة عند الطلب الرسمي.\n\n'
                  '• بوابة الدفع الإلكتروني لإتمام المعاملات المالية.\n\n'
                  '• مزودي الخدمات التقنية المرتبطين بالتطبيق.',
            ),
            _buildDivider(),
            PolicySectionWidget(
              title: 'خامسًا: حماية البيانات',
              content: 'نستخدم أحدث تقنيات الحماية لضمان خصوصيتك، وتشمل:\n\n'
                  '• تشفير البيانات الحساسة.\n\n'
                  '• مصادقة برمز تحقق عبر رقم الجوال.\n\n'
                  '• إدارة الجلسات عبر رموز توكن آمنة.',
            ),
            _buildDivider(),
            PolicySectionWidget(
              title: 'سادسًا: حقوق المستخدم',
              content: 'لديك الحق في:\n\n'
                  '• الاطلاع على بياناتك الشخصية.\n\n'
                  '• تعديل أو حذف حسابك في أي وقت.\n\n'
                  '• طلب مراجعة نشاط حسابك.\n\n'
                  '• تقديم شكوى إلى إدارة التطبيق.',
            ),
            _buildDivider(),
            PolicySectionWidget(
              title: 'سابعًا: الالتزامات القانونية',
              content: 'يقر المستخدم أنه:\n\n'
                  '• يقدم بيانات صحيحة وكاملة.\n\n'
                  '• لا يستخدم التطبيق لأي غرض غير قانوني.\n\n'
                  '• يلتزم بالقوانين المحلية المعمول بها في المملكة العربية السعودية.',
            ),
            _buildDivider(),
            PolicySectionWidget(
              title: 'ثامنًا: صلاحيات إدارة التطبيق',
              content: 'تحتفظ إدارة التطبيق بالحق في:\n\n'
                  '• قبول أو رفض طلبات تسجيل .\n\n'
                  '• حظر أي مستخدم يخالف الشروط.\n\n'
                  '• مراجعة وتحديث الشروط دون إشعار مسبق.',
            ),
            _buildDivider(),
            PolicySectionWidget(
              title: 'تاسعًا: شروط الدفع والعمولة',
              content: '• يتم الدفع المسبق قبل تنفيذ الحجز.\n\n'
                  '• تُخصم نسبة (%X) من كل حجز لصالح إدارة التطبيق.\n\n'
                  '• تُعرض تفاصيل الرصيد والمدفوعات لكل سائق في قسم "كشف الحساب".',
            ),
            _buildDivider(),
            PolicySectionWidget(
              title: 'عاشرًا: التعديلات على السياسة',
              content:
                  'يحق لتطبيق بدري تحديث هذه السياسة بما يتوافق مع التطورات القانونية أو التشغيلية. وسيتم إشعار المستخدمين بأي تحديثات عبر التطبيق أو البريد الإلكتروني.',
            ),
            _buildDivider(),
            PolicySectionWidget(
              title: 'التواصل معنا',
              content:
                  'للاستفسارات أو تقديم شكوى، يرجى التواصل معنا عبر البريد الإلكتروني:\n'
                  '📧 badryapp2013@gmail.com',
            ),
            verticalSpace(32),
            LastUpdatedWidget(),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const SizedBox(height: 16);
  }
}
