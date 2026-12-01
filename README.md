# GPMS: Graduation Project Management System

نظام إدارة مشاريع نهاية الدراسة على Salesforce Developer Edition.

## المتطلبات
- Salesforce CLI (`sf`)
- Git
- VS Code مع إضافة Salesforce Extension Pack

## الإعداد
```bash
git clone https://github.com/USERNAME/gpms.git
cd gpms
sf org login web --alias gpms-dev --set-default
```

## أوامر أساسية
```bash
# سحب التعديلات من Salesforce إلى المستودع
sf project retrieve start --source-dir force-app

# رفع الكود من المستودع إلى Salesforce
sf project deploy start --source-dir force-app

# تشغيل اختبارات Apex
sf apex run test --test-level RunLocalTests --result-format human
```

## سير العمل
- كل User Story في Jira تُنفَّذ في فرع خاص: `feature/GPMS-XX-short-name`
- الفرع يُدمج في `main` عبر Pull Request
- اذكر مفتاح الـ story في عنوان الـ PR ورسالة الـ commit

## المراجع
- وثائق المشروع في مجلد `docs/`
- القواعد المعلقة (A1 إلى A12) تُسجَّل في `docs/decisions/`
