import AustrianLawLean.ABGB.TestamentForm
import AustrianLawLean.ABGB.TestamentWiderruf
import AustrianLawLean.ABGB.TestamentVermaechtnis
import AustrianLawLean.ABGB.Erbantritt
import AustrianLawLean.AussStrG.Verlassenschaftsverfahren

/-!
# Fall 1.7: Hermanns Testamente, das Nottestament im Spital und die überschuldete Verlassenschaft

## Sachverhalt

Hermann (78) ist Witwer und hat zwei Kinder, **Lena** und **Jonas** (Jonas ist mit **Petra**
verheiratet). Im Jahr 2019 hat er ein eigenhändiges Testament geschrieben und unterschrieben: Lena
und Jonas erben je die Hälfte, Lena bekommt vorab seine Uhrensammlung (60 000 Euro) als
Vorausvermächtnis.

Im Frühjahr 2026 will er das ändern: Er diktiert dem Nachbarn **Karl** ein neues Testament, Jonas soll
alles bekommen. Hermann unterschreibt in einem Raum vor drei gleichzeitig anwesenden Zeugen: Karl (der
den Text geschrieben hat), Frau **Gruber** und Petra. Die Zeugen unterschreiben auf einem losen
zusätzlichen Blatt, weil auf der Urkunde kein Platz mehr war.

Im Juli bekommt Hermann einen Herzinfarkt. Im Spital erklärt er in Gegenwart einer Krankenschwester
(29) und seines Zimmernachbarn (66), dass Jonas alles erben soll; beide bestätigen das später
übereinstimmend. Hermann überlebt, die Gefahr ist im Juli weggefallen. Er stirbt im Dezember 2026,
fünf Monate später. Sein Nachlass hat Aktiven von 200 000 Euro (die Uhrensammlung eingerechnet), die
Verbindlichkeiten betragen 30 000 Euro.

Welches Testament gilt? Was erhält Lena aus der Uhrensammlung, wenn das Testament von 2019 gilt? Und
wie ändert sich das Bild, wenn die Verbindlichkeiten 260 000 Euro betragen, oder wenn der Nachlass
nur aus einem Konto mit 4 800 Euro besteht?

## Was der Fall zeigt

Fünf Module greifen ineinander: Form (`TestamentForm`), Widerruf (`TestamentWiderruf`), Vermächtnis
(`TestamentVermaechtnis`), Erbantritt (`Erbantritt`) und Verfahren (`Verlassenschaftsverfahren`).

* **Das Testament von 2026 scheitert zweimal:** Petra ist als Ehefrau des Erben kein fähiger Zeuge
  (§ 588 Abs 1 ABGB); ohne Petra wären die Zeugen noch auf dem losen Blatt gestanden, was nach OGH
  RS0132171 nicht genügt. Dass Karl den Text geschrieben hat, schadet nicht (§ 590). Mit einer
  fähigen Zeugin und Unterschriften auf der Urkunde selbst wäre es gültig gewesen
  (`testament_2026_scheitert_zweimal`).
* **Das Nottestament im Spital ist formgültig und wirksam:** Gefahr, zwei Zeugen, übereinstimmende
  Aussagen (§ 584 Abs 1). Es widerruft das Testament von 2019 (§ 713), solange es besteht
  (`nottestament_im_spital`).
* **Fünf Monate später ist es verfallen:** Drei Monate nach Wegfall der Gefahr gilt es als nicht
  errichtet; sein Widerruf ist im Zweifel aufgehoben (§ 584 Abs 2). Das Testament von 2019 gilt wieder.
  Wäre Hermann nach zwei Monaten gestorben, hätte Jonas allein geerbt
  (`nottestament_verfall_2019_gilt_wieder`).
* **Voraus oder hinein:** Gilt 2019, trägt Lenas Hälfte am Vorausvermächtnis mit. Nach Abzug der
  Verbindlichkeiten von 30 000 Euro bleiben 170 000 Euro: Lena erhält 60 000 Euro vorab plus die Hälfte
  vom Rest (55 000 Euro), insgesamt 115 000 Euro, Jonas 55 000 Euro. Wäre die Uhrensammlung auf ihren
  Erbteil anzurechnen (Hineinvermächtnis), erhielte Lena nur ihre 85 000 Euro
  (`lena_voraus_oder_hinein`).
* **Überschuldet (260 000 Euro):** Gibt Lena eine unbedingte Erbantrittserklärung ab, haftet sie für die
  60 000 Euro, die der Nachlass nicht deckt, persönlich (wie sich das auf Lena und Jonas als Miterben
  aufteilt, ist nicht modelliert); bedingt zahlt sie nichts und es gibt ein Inventar. Auf Antrag der Gläubiger kann das Gericht den Nachlass an Zahlungs statt überlassen, aber
  nur, solange niemand unbedingt angetreten ist (`ueberschuldete_verlassenschaft`).
* **Kleiner Nachlass (4 800 Euro):** Die Abhandlung unterbleibt, wenn niemand die Fortsetzung beantragt;
  die Angehörigen können sich zur Übernahme des Kontos ermächtigen lassen (`kleiner_nachlass`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
ABGB §§ 578 bis 580, 583, 584, 587 bis 591 (`TestamentForm`), §§ 713, 714, 717 bis 719, 721 bis 724
(`TestamentWiderruf`), §§ 647 bis 651, 653 (`TestamentVermaechtnis`), §§ 797 bis 805
(`Erbantritt`); AußStrG §§ 153, 154 (`AbhandlungUnterbleiben`, `ZahlungsStatt`), §§ 165 bis 170 (`AussStrG.Inventar`) und § 177 (`AussStrG.Einantwortung`), Gesamtausgang `Verlassenschaftsverfahren`.

## Nicht modelliert

* Ob Hermann 2019 oder im Spital testierfähig war und ob die Gefahr tatsächlich bestand (Parameter,
  hier angenommen: ja); Beweis der Zeugenaussagen.
* Pflichtteile (Lena und Jonas sind beide Pflichtteilsberechtigte; siehe `ABGB/Erbrecht`).
* Gerichtliche Details des Verfahrens (Gerichtskommissär, Kurator, Gläubigerkonvokation), Kosten.
* Die Wirkung des Vorausvermächtnisses bei Überschuldung (Kürzung der Vermächtnisse), die Haftung
  mehrerer Miterben untereinander.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 1.7: Hermanns Testamente, das Nottestament im Spital und die überschuldete Verlassenschaft (alle fünf Module) | `testament_2026_scheitert_zweimal`, `nottestament_verfall_2019_gilt_wieder`, `lena_voraus_oder_hinein`, `ueberschuldete_verlassenschaft`

namespace AustrianLawLean.Faelle.HermannsTestament

open ABGB AussStrG

/-- Die drei Zeugen von 2026, Karl als Verfasser (§ 590), Frau Gruber, und Petra als Ehefrau des
    Erben Jonas (§ 588 Abs 1). -/
def zeugen2026 : List TestamentForm.Zeuge :=
  [{ alter := 52, verfasser := true }, { alter := 61 }, { alter := 40, bedachtOderNahestehend := true }]

/-- Die drei Zeugen, wenn statt Petra eine fähige Nachbarin dabei gewesen wäre. -/
def zeugen2026Besser : List TestamentForm.Zeuge :=
  [{ alter := 52, verfasser := true }, { alter := 61 }, { alter := 44 }]

/-- Teil 1: Mit Petra fehlt es an der Zeugenfähigkeit; ohne Petra am Unterschreiben auf der Urkunde
    (RS0132171); in Ordnung ist es nur mit fähiger Zeugin und Unterschriften auf der Urkunde. -/
theorem testament_2026_scheitert_zweimal :
    TestamentForm.pruefeFremdhaendig { zeugen := zeugen2026, zeugenAufUrkunde := false }
      = .mangel .zeugeUnfaehig ∧
    TestamentForm.pruefeFremdhaendig { zeugen := zeugen2026Besser, zeugenAufUrkunde := false }
      = .mangel .zeugenNichtAufUrkunde ∧
    TestamentForm.pruefeFremdhaendig { zeugen := zeugen2026Besser } = .formgueltig := by
  decide

/-- Die Erklärung im Spital: Gefahr, mündlich, Krankenschwester (29) und Zimmernachbar (66). -/
def spital : TestamentForm.Nottestament :=
  { gefahr := true, weise := .muendlich, zeugen := [{ alter := 29 }, { alter := 66 }],
    zeugenBestaetigenUebereinstimmend := true }

/-- Teil 2: Das Nottestament ist formgültig, und Hermann (78, einsichtsfähig) kann wirksam so
    testieren. Es besteht nach zwei Monaten noch, nach fünf nicht mehr. Ohne Bestätigung der Zeugen
    wäre es ungültig. -/
theorem nottestament_im_spital :
    TestamentForm.pruefeNottestament spital = .formgueltig ∧
    TestamentForm.wirksam 78 true false (.nottestament spital) = true ∧
    TestamentForm.nottestamentBesteht (some 2) = true ∧
    TestamentForm.nottestamentBesteht (some 5) = false ∧
    TestamentForm.pruefeNottestament { spital with zeugenBestaetigenUebereinstimmend := false }
      = .mangel .nichtBestaetigt := by
  decide

/-- Teil 3: Das Nottestament hat das Testament von 2019 widerrufen. Nach zwei Monaten gilt noch das
    Nottestament, nach fünf Monaten ist der Widerruf im Zweifel aufgehoben und 2019 gilt wieder. Das
    ungültige Testament von 2026 hebt nichts auf; ein gültiges Testament hätte 2019 aufgehoben. -/
theorem nottestament_verfall_2019_gilt_wieder :
    TestamentWiderruf.fruehereWirksamNachNottestament true (some 2) = false ∧
    TestamentWiderruf.fruehereWirksamNachNottestament true (some 5) = true ∧
    TestamentWiderruf.aufhebung .testament .testament false false false = .keine ∧
    TestamentWiderruf.aufhebung .testament .testament true false false = .ganz := by
  decide

/-- Teil 4: Reinnachlass 170 000 Euro in Cent (Aktiven 200 000 Euro minus Verbindlichkeiten 30 000
    Euro), Vermächtnis 60 000 Euro, Quote jeder 1/2. Voraus: Lena erhält 115 000 Euro, hinein
    85 000 Euro; Jonas dann 55 000 Euro (Voraus) bzw. 85 000 Euro. Das Vorausvermächtnis tragen beide je
    zur Hälfte (30 000 Euro). -/
theorem lena_voraus_oder_hinein :
    TestamentVermaechtnis.gesamt .voraus 17000000 6000000 1 2 = 11500000 ∧
    TestamentVermaechtnis.gesamt .hinein 17000000 6000000 1 2 = 8500000 ∧
    17000000 - TestamentVermaechtnis.gesamt .voraus 17000000 6000000 1 2 = 5500000 ∧
    TestamentVermaechtnis.anteile 6000000 2 [1, 1] = [3000000, 3000000] := by
  decide

/-- Teil 5: Verbindlichkeiten 260 000 Euro bei Aktiven 200 000 Euro. Unbedingt: 60 000 Euro aus
    eigener Tasche; bedingt: nichts, Inventar nach § 165 Abs 1 Z 1 AußStrG. Überlassung an Zahlungs
    statt auf Gläubigerantrag nur ohne unbedingte Erbantrittserklärung; bei werthaltigem Nachlass
    (30 000 Euro Schulden) läuft das Verfahren bis zur Einantwortung. -/
theorem ueberschuldete_verlassenschaft :
    Erbantritt.eigenesVermoegen .unbedingt 20000000 26000000 = 6000000 ∧
    Erbantritt.eigenesVermoegen .bedingt 20000000 26000000 = 0 ∧
    (AussStrG.Inventar.umfang165 ⟨2026, 12, 1⟩
      { AussStrG.Inventar.musterAnlass with bedingteErklaerung := AussStrG.Inventar.istBedingt .bedingt }).map AussStrG.Inventar.inventarErforderlich = some .ja ∧
    Verlassenschaftsverfahren.ausgang
      { todestag := ⟨2026, 12, 1⟩, aktiven := 20000000, eintragungNoetig := false, passiven := 26000000, glaeubigerantrag := true, einantwortung := none }
      = some .ueberlassungAnZahlungsStatt ∧
    Verlassenschaftsverfahren.ausgang
      { todestag := ⟨2026, 12, 1⟩, aktiven := 20000000, eintragungNoetig := false, passiven := 26000000, glaeubigerantrag := true,
        unbedingteErbantritt := true, einantwortung := none } = some .verfahrenLaeuft ∧
    Verlassenschaftsverfahren.ausgang
      { todestag := ⟨2026, 12, 1⟩, aktiven := 20000000, eintragungNoetig := false, passiven := 3000000, einantwortung := some AussStrG.Einantwortung.musterLage } = some .einantwortung := by
  decide

/-- Teil 6: Nur ein Konto mit 4 800 Euro, nichts im Grundbuch: Die Abhandlung unterbleibt ohne Fortsetzungsantrag, mit Antrag nicht; wer nach der Aktenlage berufen ist, kann sich ermächtigen lassen
    (§ 153 Abs 2 AußStrG). -/
theorem kleiner_nachlass :
    Verlassenschaftsverfahren.ausgang { todestag := ⟨2026, 12, 1⟩, aktiven := 480000, eintragungNoetig := false, einantwortung := none } = some .abhandlungUnterbleibt ∧
    Verlassenschaftsverfahren.ausgang { todestag := ⟨2026, 12, 1⟩, aktiven := 480000, eintragungNoetig := false, fortsetzungsantrag := true, einantwortung := none }
      = some .verfahrenLaeuft ∧
    AussStrG.AbhandlungUnterbleiben.ermaechtigung153 ⟨2026, 12, 1⟩ .ja true true .ja = some .besteht := by
  decide

end AustrianLawLean.Faelle.HermannsTestament
