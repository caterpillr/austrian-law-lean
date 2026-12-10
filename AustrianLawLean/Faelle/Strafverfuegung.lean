import AustrianLawLean.Faelle.Verkehrskontrolle
import AustrianLawLean.AVG.Bescheid
import AustrianLawLean.ZustG.Zustellung
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VStG.Verjaehrung
import AustrianLawLean.VStG.Strafverfahren

/-!
# Fall 6.4: Strafverfügung nach der Verkehrskontrolle

## Sachverhalt

Anschluss an Fall 6.3 (`Faelle/Verkehrskontrolle.lean`): Mara wurde am Freitag, dem 4. Dezember 2026,
mit 73 statt 50 km/h im Ortsgebiet angehalten (23 km/h zu viel, § 99 Abs 3 lit a StVO, Strafrahmen bis
726 Euro). Die Behörde erlässt auf Grund der dienstlichen Wahrnehmung des Organs am Montag, dem
14. Dezember 2026, eine Strafverfügung über 150 Euro (die Höhe ist hier angenommen). Der Postbote trifft
Mara nicht an; die Strafverfügung wird am Freitag, dem 18. Dezember 2026, hinterlegt, die Verständigung
liegt ordnungsgemäß im Briefkasten. Mara möchte Einspruch erheben. Wann endet die Frist? Was geschieht,
wenn Mara bis 22. Dezember verreist war? Wie weit reicht das Straferkenntnis nach dem Einspruch? Wann
verjährt die Tat, wann die Strafe? Und wann muss sie gegen das Straferkenntnis, das ihr am Donnerstag,
dem 8. April 2027, zugestellt wird, Beschwerde erheben? Hätte ein Organmandat gereicht?

## Was der Fall zeigt

* **Einspruchsfrist über den Jahreswechsel (`mara_einspruchsfrist`):** Die Hinterlegung gilt mit dem
  ersten Tag der Abholfrist (18. Dezember) als Zustellung (§ 17 Abs 3 ZustG). Die zwei Wochen
  (§ 49 Abs 1 VStG) enden rechnerisch am Freitag 1. Jänner 2027 (Feiertag), dann Samstag und Sonntag,
  also am Montag 4. Jänner 2027 (§ 33 Abs 2 AVG). War Mara verreist und konnte deshalb nicht rechtzeitig
  Kenntnis erlangen, wird die Zustellung am Tag nach der Rückkehr wirksam (23. Dezember); die Frist endet
  dann am Donnerstag 7. Jänner 2027, weil der 6. Jänner ein Feiertag ist.
* **Wirkung des Einspruchs (`mara_einspruch_wirkung`):** Ein rechtzeitiger Einspruch führt zum
  ordentlichen Verfahren, ein verspäteter lässt die Strafverfügung vollstreckbar werden. Das Straferkenntnis
  darf nicht über 150 Euro liegen (§ 49 Abs 2 VStG).
* **Verjährung (`mara_verjaehrung`):** Die Strafverfügung ist eine Verfolgungshandlung; das Straferkenntnis
  am 8. April 2027 liegt innerhalb der drei Jahre bis 4. Dezember 2029.
* **Beschwerde (`mara_beschwerde`):** Vier Wochen ab Zustellung des Straferkenntnisses am Donnerstag
  8. April 2027 enden rechnerisch am Donnerstag 6. Mai 2027 (Christi Himmelfahrt), also am Freitag
  7. Mai 2027. Die rechtzeitige Beschwerde hat aufschiebende Wirkung (§ 13 Abs 1 VwGVG).
* **Falls der Einspruch zu spät kommt (`mara_wiedereinsetzung`):** Wiedereinsetzung gibt es nur für ein
  unvorhergesehenes oder unabwendbares Ereignis ohne gröberes Verschulden und binnen zwei Wochen ab
  Wegfall des Hindernisses (§ 71 AVG); „ich habe es vergessen“ wäre grobes Verschulden (Eingabe).
* **Organmandat und Strafverfügung (`mara_verfahrensart`):** 150 Euro sind zu viel für eine
  Organstrafverfügung (höchstens 90 Euro), aber im Rahmen der Strafverfügung (höchstens 600 Euro).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026. Der Wortlaut steht in den importierten Modulen: AVG § 33
(`NOR40254631`), § 71 (`NOR40254634`); ZustG § 17 (`NOR40096031`); VwGVG § 7 (`NOR40235305`), § 13
(`NOR40235307`); VStG § 31 (`NOR40205633`), § 32 (`NOR40205634`), § 47 (`NOR40280808`), § 49
(`NOR40205647`), § 50 (`NOR40280811`); StVO § 99 (`NOR40280099`).

## Nicht modelliert

* Die Höhe der Strafe (Ermessen nach § 19 VStG; 150 Euro angenommen), die Ersatzfreiheitsstrafe, Kosten.
* Die Vormerkung im Führerscheinregister und die Nachschulung (Rechtskraft der Strafverfügung ist
  Voraussetzung der Vormerkung, siehe Fall 6.3), der Alkoholvorfall (Strafrahmen mindestens 300 Euro,
  getrennt zu behandeln), Kumulation.
* Revision an den Verwaltungsgerichtshof, Zuständigkeit des Landesverwaltungsgerichts, Inhalt von
  Einspruch und Beschwerde.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Strafverfuegung

open AVG.Fristen ZustG.Zustellung VwGVG VStG

/-- Tag der Hinterlegung. -/
def hinterlegt : Tag := tagNr 2026 12 18

set_option maxRecDepth 20000 in
/-- Teil 1: Einspruchsfrist. Ohne Abwesenheit zugestellt am 18. Dezember, Einspruch bis Montag
    4. Jänner 2027; bei Rückkehr am 22. Dezember zugestellt am 23. Dezember und Frist bis Donnerstag
    7. Jänner 2027. Am 5. Jänner (bzw. 8. Jänner) wäre der Einspruch verspätet. -/
theorem mara_einspruchsfrist :
    zustellungHinterlegung kalender2026 { beginn := hinterlegt } = .zugestellt hinterlegt ∧
    Strafverfahren.einspruchRechtzeitig kalender2026 hinterlegt (tagNr 2027 1 4) = true ∧
    Strafverfahren.einspruchRechtzeitig kalender2026 hinterlegt (tagNr 2027 1 5) = false ∧
    zustellungHinterlegung kalender2026 { beginn := hinterlegt, rueckkehr := some (tagNr 2026 12 22) }
      = .zugestellt (tagNr 2026 12 23) ∧
    Strafverfahren.einspruchRechtzeitig kalender2026 (tagNr 2026 12 23) (tagNr 2027 1 7) = true ∧
    Strafverfahren.einspruchRechtzeitig kalender2026 (tagNr 2026 12 23) (tagNr 2027 1 8) = false := by
  decide

/-- Teil 2: Wirkung. Rechtzeitiger Einspruch gegen alles: ordentliches Verfahren, das Straferkenntnis
    bleibt bei höchstens 150 Euro (auch wenn die Behörde 300 Euro für angemessen hielte); verspätet:
    Vollstreckung der Strafverfügung. Im Rahmen des § 99 Abs 3 lit a StVO liegen 150 Euro. -/
theorem mara_einspruch_wirkung :
    Strafverfahren.wirkung true false false = .ordentlichesVerfahren ∧
    Strafverfahren.wirkung false false false = .strafverfuegungVollstrecken ∧
    Strafverfahren.strafeNachEinspruch 150 300 = 150 ∧
    Strafverfahren.imStrafrahmen (StVO.Geschwindigkeit.strafrahmen .abs3litA).1
      (StVO.Geschwindigkeit.strafrahmen .abs3litA).2 150 = true ∧
    Verkehrskontrolle.ueberschreitung = 23 := by
  decide

/-- Teil 3: Verjährung. Verfolgungshandlung am 14. Dezember 2026, Straferkenntnis am 8. April 2027:
    nicht verjährt. Die drei Jahre der Strafbarkeit enden am 4. Dezember 2029; die Strafe darf, wenn sie
    am 7. Mai 2027 rechtskräftig würde, bis 7. Mai 2030 vollstreckt werden. -/
theorem mara_verjaehrung :
    Verjaehrung.pruefe none Verjaehrung.tat20261204 0 [tagNr 2026 12 14] (tagNr 2027 4 8)
      = .nichtVerjaehrt ∧
    Verjaehrung.strafbarkeitsfristEnde Verjaehrung.tat20261204 0 = tagNr 2029 12 4 ∧
    Verjaehrung.vollstreckbar ⟨2027, 5, 7⟩ 0 (tagNr 2030 5 7) = true ∧
    Verjaehrung.vollstreckbar ⟨2027, 5, 7⟩ 0 (tagNr 2030 5 8) = false := by
  decide

/-- Teil 4: Beschwerde gegen das Straferkenntnis, zugestellt am Donnerstag 8. April 2027: Ende am
    Freitag 7. Mai 2027, weil der 6. Mai (Christi Himmelfahrt) frei ist. Die rechtzeitige Beschwerde hat
    aufschiebende Wirkung, die verspätete nicht. -/
theorem mara_beschwerde :
    Strafverfahren.rechtsbehelf .ordentlich = .beschwerde ∧
    Beschwerde.beschwerdefristEnde kalender2026 .bescheid (tagNr 2027 4 8) = tagNr 2027 5 7 ∧
    Beschwerde.zulaessigkeit kalender2026 .bescheid false (some (tagNr 2027 4 8)) (tagNr 2027 5 7)
      = .zulaessig ∧
    Beschwerde.zulaessigkeit kalender2026 .bescheid false (some (tagNr 2027 4 8)) (tagNr 2027 5 8)
      = .verspaetet ∧
    Beschwerde.aufschiebendeWirkung .bescheid .zulaessig false = some true ∧
    Beschwerde.aufschiebendeWirkung .bescheid .verspaetet false = some false := by
  decide

/-- Teil 5: Hat Mara den Einspruch versäumt, weil sie unvorhergesehen im Krankenhaus lag (entlassen am
    Montag 11. Jänner 2027), kommt Wiedereinsetzung bis 25. Jänner in Betracht, bei grobem Verschulden nie. Angenommen (Wertung,
    seit AP 177 ausdrücklich): Mara erleidet durch die Versäumung einen Rechtsnachteil (`rechtsnachteil := .ja`). -/
theorem mara_wiedereinsetzung :
    AVG.Bescheid.entscheide kalender2026
      { grund := .ereignis true true .mindererGrad, wegfall := tagNr 2027 1 11,
        antragTag := tagNr 2027 1 25, rechtsnachteil := .ja } = .zuBewilligen ∧
    AVG.Bescheid.entscheide kalender2026
      { grund := .ereignis true true .grob, wegfall := tagNr 2027 1 11,
        antragTag := tagNr 2027 1 25, rechtsnachteil := .ja } = .keinGrund := by
  decide

/-- Teil 6: Verfahrensart. Für 150 Euro wegen dienstlicher Wahrnehmung ist die Strafverfügung möglich,
    die Organstrafverfügung nicht (höchstens 90 Euro); 90 Euro wären ein Organmandat gewesen. Gegen
    das Organmandat gäbe es keinen Rechtsbehelf. -/
theorem mara_verfahrensart :
    Strafverfahren.strafverfuegungMoeglich .dienstlicheWahrnehmung 150 = true ∧
    Strafverfahren.organstrafverfuegungMoeglich .dienstlicheWahrnehmung true true 150 = false ∧
    Strafverfahren.organstrafverfuegungMoeglich .dienstlicheWahrnehmung true true 90 = true ∧
    Strafverfahren.rechtsbehelf .organstrafverfuegung = .keiner := by
  decide

end AustrianLawLean.Faelle.Strafverfuegung
