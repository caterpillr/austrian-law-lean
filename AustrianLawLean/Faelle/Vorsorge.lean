import AustrianLawLean.ABGB.Erwachsenenschutz
import AustrianLawLean.ABGB.ErwachsenenschutzBehandlung
import AustrianLawLean.PatVG.Patientenverfuegung

/-!
# Fall 1.6: Vorsorgevollmacht, Patientenverfügung und die Demenz des Vaters

## Sachverhalt

Anton ist 81 und leidet an fortgeschrittener Demenz. Im Mai 2019 hat er zwei Dinge geregelt: Vor einem
Rechtsanwalt errichtete er höchstpersönlich und schriftlich eine Vorsorgevollmacht für seine Tochter
Berta (Vermögen und medizinische Behandlung), nach persönlicher Belehrung, die in der Urkunde
dokumentiert ist. Vor einem Notar errichtete er, nach umfassender Aufklärung durch seine Hausärztin, eine
Patientenverfügung, in der er künstliche Beatmung konkret ablehnt und zutreffend begründet, warum. Es ist
Dezember 2026, das sind 91 Monate seit der Errichtung; erneuert hat er die Verfügung nie.

Die Anwältin hat den Vorsorgefall noch nicht ins Zentrale Vertretungsverzeichnis eintragen lassen. Darf
Berta schon handeln? Anton kauft beim Hausierer ein teures Zeitschriftenabo und beim Bäcker drei Semmeln;
was gilt? Anton bekommt eine Lungenentzündung, und die Ärzte erwägen die künstliche Beatmung: Berta
würde zustimmen. Gilt die Verfügung noch, wenn er vor neun Jahren (110 Monate) errichtet hätte, und
macht es einen Unterschied, ob er sie zu einem Zeitpunkt, als er noch entscheidungsfähig war, hätte
erneuern können? Später soll der Blinddarm raus; Anton sagt, er wolle nicht. Und: Antons Bruder Karl
hat gar nichts geregelt; sein Neffe Nils möchte ihn vertreten. Wie lange?

## Was der Fall zeigt

Drei Module wirken zusammen: Vertretungsarten, Beginn und Ende (`ABGB.Erwachsenenschutz`), Zustimmung
zur Behandlung (`ABGB.ErwachsenenschutzBehandlung`) und Patientenverfügung (`PatVG.Patientenverfuegung`).

* **Eintragung entscheidet:** Die Vorsorgevollmacht ist erst mit der Eintragung des Vorsorgefalls
  wirksam (§ 245 Abs 1 ABGB). Bis dahin ist Antons Handeln ohne wirksamen Vertreter zur Gänze
  unwirksam, außer beim Alltagsgeschäft, das mit der Erfüllung rückwirkend wirksam wird
  (`vorsorgevollmacht_und_alltag`). Nach der Eintragung ist das Zeitschriftenabo schwebend, bis Berta
  genehmigt.
* **Die verbindliche Verfügung geht Berta vor:** Nach 91 Monaten ist die vollständige Verfügung noch
  verbindlich (Frist 96 Monate, § 7 Abs 1 PatVG); die Beatmung unterbleibt, auch wenn Berta zustimmen
  würde (§ 253 Abs 4 ABGB) (`beatmung_unterbleibt`).
* **Nach neun Jahren, aber nicht entscheidungsfähig:** Die Verbindlichkeit besteht fort, wenn Anton die
  Entscheidungsfähigkeit innerhalb der 96 Monate verloren hat und deshalb nicht erneuern konnte (§ 7 Abs 5
  PatVG); verlor er sie erst nach Ablauf der Frist, ist die Verfügung nur noch beachtlich (§ 8 PatVG), denn
  nach den Erläuterungen zur Regierungsvorlage (1299 der Beilagen XXII. GP, zu § 7) zählt nur, dass eine
  „zeitgerechte Erneuerung nicht stattfinden kann“. Hätte er erneuern können, wäre die Verfügung nach
  110 Monaten ebenfalls nur noch beachtlich; dann entscheidet Berta (`verfuegung_nach_neun_jahren`).
* **Ablehnung und Notfall:** Lehnt Anton die Operation ab, braucht Berta die Genehmigung des Gerichts
  (§ 254 Abs 1); droht mit der Verzögerung Lebensgefahr, ist weder ihre Zustimmung noch die des Gerichts
  nötig (§ 253 Abs 3, § 254 Abs 3) (`blinddarm`).
* **Ohne Vorsorge:** Für Karl ist der Neffe als nächster Angehöriger (§ 268 Abs 2) gesetzlicher
  Erwachsenenvertreter, wenn Karl keinen Vertreter hat, nicht mehr wählen kann und nicht widersprochen
  hat; die gesetzliche Vertretung entsteht mit der Eintragung und endet nach drei Jahren, sofern sie nicht
  erneut eingetragen wird (§ 246 Abs 1 Z 5), die gerichtliche erst nach fünf (`karl_ohne_vorsorge`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
ABGB § 242 (`NOR40193048`), § 245 (`NOR40193051`), § 246 (`NOR40269688`), § 252 (`NOR40193058`), § 253
(`NOR40193059`), § 254 (`NOR40193060`), § 257 (`NOR40193063`), § 262 (`NOR40193068`), § 268
(`NOR40193023`), § 271 (`NOR40193026`), § 865 (`NOR40193077`); PatVG § 4 (`NOR40077276`), § 5
(`NOR40205086`), § 6 (`NOR40211861`), § 7 (`NOR40211862`), § 8 (`NOR40211863`), § 10 (`NOR40077282`).

## Nicht modelliert

* Ob Anton entscheidungsfähig ist (hier angenommen: nein), ob die Verfügung die Lungenentzündung und die
  Beatmung konkret erfasst und die Folgen zutreffend einschätzt (angenommen), ob es Hinweise auf ihre
  Unwirksamkeit gibt (angenommen: nein), ob sich die medizinische Wissenschaft im Hinblick auf den Inhalt wesentlich
  geändert hat (§ 10 Abs 1 Z 3 PatVG, angenommen: nein; bei offener Wertung wäre der Status `unwirksamkeitOffen`,
  den `Behandlung.mitVerfuegung` nach der ausgewiesenen Modellannahme zu „Hinweise“ in § 253 Abs 4 ABGB als Hinweis
  auf die Unwirksamkeit ansetzt).
* Das Verfahren der Eintragung, die Erwachsenenvertreter-Verfügung, Gerichtsverfahren, Pflichten des
  Vertreters, Entschädigung. Die Abfolge nach dem Notfall (§ 253 Abs 3 Satz 2) nur als Pflicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 1.6: Vorsorgevollmacht, Patientenverfügung und die Demenz des Vaters | `beatmung_unterbleibt`, `verfuegung_nach_neun_jahren`, `karl_ohne_vorsorge`

namespace AustrianLawLean.Faelle.Vorsorge

open ABGB.Erwachsenenschutz ABGB.ErwachsenenschutzBehandlung PatVG.Patientenverfuegung
open Grundlagen.Fristende (argKalender)

/-- Die Form der Vorsorgevollmacht: höchstpersönlich, schriftlich, vor einem Rechtsanwalt,
    belehrt und dokumentiert (§ 262). -/
def vollmachtForm : Form :=
  { hoechstpersoenlich := true, schriftlich := true, vorBerufsperson := true, belehrt := true,
    belehrungDokumentiert := true }

/-- Antons Patientenverfügung: vor dem Notar, mit Aufklärung, konkret, Folgen eingeschätzt. -/
def antonsVerfuegung : Verfuegung := vollstaendig

/-- Berta ist für Vermögen und medizinische Behandlung vertretungsbefugt. -/
def bertaBereiche : List Bereich := [.vermoegen, .medizin]

/-- Teil 1: Die Form ist gewahrt. Solange der Vorsorgefall nicht eingetragen ist, ist die Vollmacht nicht
    wirksam; Antons Zeitschriftenabo (kein Alltagsgeschäft) ist ohne wirksamen Vertreter unwirksam, die
    drei Semmeln werden mit der Bezahlung rückwirkend wirksam (§ 242 Abs 3). Nach der Eintragung ist
    das Abo schwebend, bis Berta genehmigt, und dann wirksam. -/
theorem vorsorgevollmacht_und_alltag :
    vollmachtForm.erfuellt = true ∧
    entstanden .vorsorgevollmacht false false = false ∧
    ({ entscheidungsfaehig := false } : Handeln).wirkung = .unwirksam ∧
    ({ entscheidungsfaehig := false, alltagsgeschaeft := true } : Handeln).wirkung
      = .wirksamErstMitErfuellung ∧
    ({ entscheidungsfaehig := false, alltagsgeschaeft := true, erfuellt := true } : Handeln).wirkung
      = .wirksam ∧
    entstanden .vorsorgevollmacht true false = true ∧
    ({ entscheidungsfaehig := false, vertretungsbefugt := true } : Handeln).wirkung
      = .schwebendBisGenehmigung ∧
    ({ entscheidungsfaehig := false, vertretungsbefugt := true, vertreterGenehmigt := true } :
      Handeln).wirkung = .wirksam := by
  decide

/-- Teil 2: Nach 91 Monaten ist die Verfügung verbindlich; die Beatmung unterbleibt, obwohl die
    zustimmungsbefugte Berta zustimmen würde. (Annahme: Die Wissenschaft hat sich nicht wesentlich geändert,
    § 10 Abs 1 Z 3 PatVG; `vollstaendig` setzt `wissenschaftWesentlichGeaendert := .nein`.) -/
theorem beatmung_unterbleibt :
    status antonsVerfuegung 91 = .verbindlich ∧
    (({ entscheidungsfaehig := false, vertreterBereiche := bertaBereiche } : Behandlung).mitVerfuegung
      (status antonsVerfuegung 91)).zustimmung = .unterbleibt := by
  decide

/-- Variante zu Teil 2 (Annahme zu „Hinweise“, § 253 Abs 4 ABGB): Bleibt offen, ob sich die medizinische
    Wissenschaft wesentlich geändert hat (§ 10 Abs 1 Z 3 PatVG, `.offen`), ist der Status `unwirksamkeitOffen`.
    `Behandlung.mitVerfuegung` setzt `hinweiseUnwirksam := true`, sodass die Behandlung nicht nach § 253 Abs 4
    unterbleibt, sondern Bertas Zustimmung maßgeblich wird. -/
theorem beatmung_bei_offener_wirksamkeit :
    let vOffen := { antonsVerfuegung with wissenschaftWesentlichGeaendert := .offen }
    let b := ({ entscheidungsfaehig := false, vertreterBereiche := bertaBereiche } : Behandlung).mitVerfuegung
      (status vOffen 91)
    status vOffen 91 = .unwirksamkeitOffen ∧
    b.hinweiseUnwirksam = true ∧
    b.zustimmung = .vertreter := by
  decide

/-- Teil 3: Nach 110 Monaten wäre die Verfügung bei einem Patienten, der noch hätte erneuern können, nur
    noch beachtlich und bindet Berta nicht; dann ist ihre Zustimmung maßgeblich. Hat Anton die
    Entscheidungsfähigkeit schon im Monat 80 verloren (innerhalb der 96 Monate), bleibt sie verbindlich
    (§ 7 Abs 5 PatVG); verlor er sie erst im Monat 100, ist sie nur beachtlich. -/
theorem verfuegung_nach_neun_jahren :
    status antonsVerfuegung 110 = .beachtlich ∧
    (({ entscheidungsfaehig := false, vertreterBereiche := bertaBereiche } : Behandlung).mitVerfuegung
      (status antonsVerfuegung 110)).zustimmung = .vertreter ∧
    status { antonsVerfuegung with verlustMonat := some 80 } 110 = .verbindlich ∧
    status { antonsVerfuegung with verlustMonat := some 100 } 110 = .beachtlich ∧
    (({ entscheidungsfaehig := false, vertreterBereiche := bertaBereiche } : Behandlung).mitVerfuegung
      (status { antonsVerfuegung with verlustMonat := some 80 } 110)).zustimmung = .unterbleibt := by
  decide

/-- Teil 4: Blinddarm. Ohne Ablehnung stimmt Berta zu. Lehnt Anton ab, braucht sie die Genehmigung des
    Gerichts. Droht mit der Verzögerung Lebensgefahr, ist nichts davon nötig. -/
theorem blinddarm :
    ({ entscheidungsfaehig := false, vertreterBereiche := bertaBereiche } : Behandlung).zustimmung
      = .vertreter ∧
    ({ entscheidungsfaehig := false, vertreterBereiche := bertaBereiche, lehntAb := true } :
      Behandlung).zustimmung = .vertreterMitGericht ∧
    ({ entscheidungsfaehig := false, vertreterBereiche := bertaBereiche, lehntAb := true,
       notfall := true } : Behandlung).zustimmung = .keineZustimmungNoetigNotfall ∧
    nachNotfall true = .beginnenUndZustimmungEinholen := by
  decide

/-- Karl: volljährig, beeinträchtigt, ohne Vertreter, kann nicht mehr wählen, Neffe Nils ist nächster
    Angehöriger, kein Widerspruch. -/
def karl : Lage := { naechsterAngehoeriger := true }

/-- Teil 5: Für Karl kommt die gesetzliche Erwachsenenvertretung durch Nils in Betracht. Sie entsteht
    mit der Eintragung, nicht schon mit der Absprache. Bei einer Eintragung am 1. 12. 2026 besteht sie ohne erneute Eintragung bis zum
    1. 12. 2029, einem Samstag; ob die neue Eintragung am Montag danach noch reicht, ist `offen`. Die gerichtliche (die einträte, wenn Karl vorab widersprochen hätte) dauert bei einem Beschluss vom selben Tag höchstens bis zum
    1. 12. 2031. Mit Widerspruch endet die gesetzliche früher. -/
theorem karl_ohne_vorsorge :
    welcheArt karl = some .gesetzlich ∧
    entstanden .gesetzlich false false = false ∧ entstanden .gesetzlich true false = true ∧
    abgelaufen (argKalender .offen) .gesetzlich abDezember2026 ⟨2029, 12, 1⟩ = .nein ∧
    abgelaufen (argKalender .offen) .gesetzlich abDezember2026 ⟨2029, 12, 3⟩ = .offen ∧
    abgelaufen (argKalender .offen) .gesetzlich abDezember2026 ⟨2029, 12, 4⟩ = .ja ∧
    welcheArt { karl with widerspruchRegistriert := true } = some .gerichtlich ∧
    abgelaufen (argKalender .offen) .gerichtlich abDezember2026 ⟨2031, 12, 1⟩ = .nein ∧
    abgelaufen (argKalender .offen) .gerichtlich abDezember2026 ⟨2031, 12, 2⟩ = .ja ∧
    beendetDurch .gesetzlich .widerspruchEingetragen = true := by
  decide +kernel

end AustrianLawLean.Faelle.Vorsorge
