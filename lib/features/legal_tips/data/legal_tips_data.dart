import '../../rights/domain/basic_right.dart';
import '../domain/legal_tip.dart';

/// Short everyday legal awareness tips for Indian citizens with links to
/// supporting official information where available.
const List<LegalTip> kLegalTips = [
  LegalTip(
    id: 'tip_invoice',
    category: 'Shopping & Consumer',
    title: 'Always Ask for a Bill or Invoice',
    tip:
        'A printed or digital GST invoice is your strongest proof for warranty '
        'claims, returns, or filing a complaint on the National Consumer Helpline.',
    officialSource: OfficialSource(
      label: 'National Consumer Helpline',
      url: 'https://consumerhelpline.gov.in/',
    ),
  ),
  LegalTip(
    id: 'tip_unboxing',
    category: 'Online Orders',
    title: 'Record an Unboxing Video',
    tip:
        'For electronics or high-value deliveries, record a continuous video '
        'showing the sealed package label and opening it—it speeds up replacements.',
    officialSource: OfficialSource(
      label: 'E-Daakhil Consumer Portal',
      url: 'https://edaakhil.nic.in/',
    ),
  ),
  LegalTip(
    id: 'tip_upi_pin',
    category: 'Digital Safety',
    title: 'No PIN Needed to Receive Money',
    tip:
        'You only enter your UPI PIN when paying money, never when receiving '
        'a refund or prize. Report fraud within minutes on 1930.',
    officialSource: OfficialSource(
      label: 'National Cyber Crime Portal',
      url: 'https://cybercrime.gov.in/',
    ),
  ),
  LegalTip(
    id: 'tip_digilocker',
    category: 'Road & Travel',
    title: 'Keep RC & Licence in DigiLocker',
    tip:
        'Digital Driving Licences and RC copies stored in DigiLocker or '
        'mParivahan are legally valid across India under the Motor Vehicles Act.',
    officialSource: OfficialSource(
      label: 'Parivahan Sewa Portal',
      url: 'https://parivahan.gov.in/',
    ),
  ),
  LegalTip(
    id: 'tip_written_trail',
    category: 'Everyday Disputes',
    title: 'Keep a Written Trail',
    tip:
        'Whenever you raise a complaint with a landlord, employer, bank, or '
        'seller, follow up by email or message so dates and promises are recorded.',
  ),
  LegalTip(
    id: 'tip_rti_10',
    category: 'Public Services',
    title: 'Track Delayed Public Work via RTI',
    tip:
        'If a government office delays your application without reason, you can '
        'ask for its current file status through an RTI application for ₹10.',
    officialSource: OfficialSource(
      label: 'RTI Online Portal',
      url: 'https://rtionline.gov.in/',
    ),
  ),
];
