import AustrianLawLean.GGG.TarifBetraege
import AustrianLawLean.GGG.Eintragungsgebuehr

/-!
# Tarifpost 9: Grundbuch (GGG § 32)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 32 (`NOR40280379`);
frühere Fassungen der Tarifpost 9: `NOR40254325`, `NOR40260993`, `NOR40280378`.

Zitate:
* **TP 9 lit a GGG:** „Eingaben (Protokollaranträge) um Eintragung in das Grundbuch (Landtafel, Eisenbahnbuch, Bergbuch); 47 Euro“.
* **TP 9 Anm 1a GGG:** „Wenn nicht die Eingabe und sämtliche Urkunden im elektronischen Rechtsverkehr übermittelt werden, erhöht
  sich die Eingabengebühr um 19 Euro“.
* **TP 9 lit e Z 1 GGG:** „Vollabfrage einer Einlagezahl (GB-Auszug aktuell) je abgefragter EZ 3,76 Euro“; lit d „Auszug aus dem
  Hauptbuch des Grundbuchs und aus dessen Hilfsverzeichnissen 15 Euro“.
* **TP 9 Anm 17 GGG:** „Wenn Eigentümer Einlagezahlen unmittelbar elektronisch über JustizOnline abfragen, bei denen sie selbst
  im B-Blatt aufscheinen, entfällt die Gebühr nach Tarifpost 9 lit. e Z 1. Bei Miteigentum an der Liegenschaft setzt dies voraus,
  dass die Abfrage auf den eigenen Eigentümernamen eingeschränkt wird.“

## Zeit

Anm 4a gilt ab dem Tag nach der Kundmachung von BGBl. I Nr. 62/2026 (30. Juli 2026), Anm 5 zweiter Satz für Eintragungen nach dem
31. Juli 2026, Anm 17 für Abfragen nach dem 30. September 2026 (Art. VI Z 85).

## Rechtsprechung

Abfrage beim RIS am 24. Dezember 2026: `GGG TP9` beim VwGH 160 Treffer, die ersten 10 im Volltext gelesen; die übrigen nicht.

* VwGH 16. November 2026, Ra 2026/16/0049: Jede neuerliche Eintragung zum Erwerb eines Pfandrechts (etwa nach neuer
  Nutzwertfestsetzung) löst eine weitere Eintragungsgebühr aus; die Befreiung nach Anm 12 lit d gilt auch für Pfandrechte.
* VwGH 20. April 2026, Ra 2025/16/0073: Fällt die Grundlage der Eintragung später weg, entsteht kein Anspruch auf Rückzahlung.

## Nicht modelliert

* @nicht-modelliert art1p32/s3: Anmerkung über die Aufhebung der lit. c (kein Regelungsinhalt)
* @nicht-modelliert art1p32/s4: letzter Satz der Anm 10 (keine Gebühren nach lit. b Z 5 bei bloßen Berichtigungen); die Voraussetzungen der Anm 10 sind grundbuchsrechtlich

* Die Prozentsätze der lit b Z 1, 3, 4 bis 6 stehen im Modul `GGG.Eintragungsgebuehr`; § 25 (Bemessung).
* Anm 7 bis 10a (Simultanhypothek, keine Eintragung zum Pfandrechtserwerb, angemerkter Rang): Die Voraussetzungen sind
  grundbuchsrechtlich; Anm 12 (Befreiungen) nur als Ergebnis `gebuehrNachAnm12`.
* Anm 13 und 14 (Zuschläge der Übermittlungsstellen, Vertragswege).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ Art. 1 32 GGG, Tarifpost 9 | `ggg32_tp9_eigentuemer_abfrage_frei`

namespace AustrianLawLean.GGG.TarifGrundbuch

open AustrianLawLean.Grundlagen AustrianLawLean.GGG.TarifBetraege

/-- TP 9 lit a mit Anm 1a (19 Euro Zuschlag ohne vollständigen elektronischen Rechtsverkehr), 2 (nur einmal bei mehreren
    Grundbuchsgerichten), 3 (Hinterlegung wie Eintragung), 4 und 4a (frei).
    @key 10002667/art1p32/t1/satz1 -/
def eingabengebuehr (vollstaendigImErv loeschungVonAmtsWegenOderBerichtigung mitteilungVonAmtsWegen : Bool) (tag : Datum) :
    Option Nat :=
  if Datum.lt tag beginn then none
  else if loeschungVonAmtsWegenOderBerichtigung then some 0
  else if mitteilungVonAmtsWegen && !(Datum.lt tag ⟨2026, 7, 30⟩) then some 0
  else match (⟨4700, 5800, 6100⟩ : Betrag).am tag, (⟨1900, 2300, 2400⟩ : Betrag).am tag with
    | some g, some z => some (if vollstaendigImErv then g else g + z)
    | _, _ => none

/-- lit b Z 2: Vormerkung zum Erwerb des Eigentums oder Baurechts.
    @key 10002667/art1p32/litb/satz1 -/
def vormerkung (tag : Datum) : Option Nat := (⟨7900, 9700, 10300⟩ : Betrag).am tag

/-- lit b Anm 5: Die Eintragungsgebühr fällt auch bei Grundbuchsberichtigung auf Ansuchen an, außer die Berichtigung behebt eine
    ausschließlich auf einem Gerichtsfehler beruhende Löschung (Eintragungen nach dem 31. Juli 2026).
    @key 10002667/art1p32/t1/satz4 -/
def gebuehrBeiBerichtigung (nurGerichtsfehler : Bool) (tag : Datum) : Bool :=
  !(nurGerichtsfehler && !(Datum.lt tag ⟨2026, 8, 1⟩))

/-- lit b Anm 6: Bei Abbuchung und Einziehung ermäßigt sich die Gebühr nach Z 1 oder 3 um 23 Euro (Fußnoten 28, 30). -/
def nachAbbuchung (gebuehr : Nat) (abbuchungUndEinziehung : Bool) (tag : Datum) : Option Nat :=
  ((⟨2300, 2800, 3000⟩ : Betrag).am tag).map (fun r => if abbuchungUndEinziehung then gebuehr - r else gebuehr)

/-- lit b Anm 11: Bei einer nicht verbücherten Liegenschaft kostet die Hinterlegung oder pfandweise Beschreibung dieselbe Gebühr
    wie die Eintragung; die Einreihung einer Löschungsurkunde ist frei.
    @key 10002667/art1p32/s1/satz2 -/
def hinterlegungsgebuehr (loeschungsurkunde : Bool) (wieEintragung : Nat) : Nat := if loeschungsurkunde then 0 else wieEintragung

/-- lit b Anm 12: befreite Eintragungen. -/
inductive Anm12 where
  | andereRechte
  | rangordnungNachParagraph53GBG
  | abschreibungOhneEigentumsaenderung
  | geringfuegigeTeileOhneWertaenderung
  | ersatzhypothek222EO
  | pfandrechtBeiErloeschenDesBaurechts
  deriving DecidableEq, Repr

/-- lit b Anm 12: Fällt die Eintragung unter einen dieser Fälle, kostet sie keine Eintragungsgebühr; sonst die Gebühr `gebuehr`. -/
def gebuehrNachAnm12 (fall : Option Anm12) (gebuehr : Nat) : Nat := if fall.isSome then 0 else gebuehr

/-- Die Auszüge und Abfragen nach lit d und e (`e1` bis `e17` wie im Tarif). -/
inductive Abfrage where
  | auszugHauptbuch
  | vollabfrage
  | teilblatt
  | tagebuchzahl
  | urkunde
  | personenverzeichnis
  | historischFuenfJahre
  | historischUnbegrenzt
  | kgAenderungsdaten
  | tzZusatzinformation
  | kaufvertragssuche
  | liegenschaftsgruppe
  | dkmBis500
  | dkmBis1000
  | dkmBis2000
  | gstOhneAdresseBis10
  | gstOhneAdresseBis100
  | gstMitAdresseBis10
  | gstMitAdresseBis100
  | adresssucheBis10
  | adresssucheBis100
  | adresssucheBis1000
  /-- Z 17: Abfrage von Körperschaften öffentlichen Rechts und der Österreichischen Nationalbank. -/
  | koerperschaft
  deriving DecidableEq, Repr

/-- Der Betrag je abgefragter Einheit. -/
def abfragebetrag : Abfrage → Betrag
  | .auszugHauptbuch => ⟨1500, 1800, 1900⟩
  | .vollabfrage => ⟨376, 463, 489⟩
  | .teilblatt => ⟨200, 246, 260⟩
  | .tagebuchzahl => ⟨47, 58, 61⟩
  | .urkunde => ⟨117, 144, 152⟩
  | .personenverzeichnis => ⟨188, 231, 244⟩
  | .historischFuenfJahre => ⟨188, 231, 244⟩
  | .historischUnbegrenzt => ⟨447, 550, 580⟩
  | .kgAenderungsdaten => ⟨47, 58, 61⟩
  | .tzZusatzinformation => ⟨188, 231, 244⟩
  | .kaufvertragssuche => ⟨188, 231, 244⟩
  | .liegenschaftsgruppe => ⟨188, 231, 244⟩
  | .dkmBis500 => ⟨376, 463, 489⟩
  | .dkmBis1000 => ⟨1300, 1600, 1700⟩
  | .dkmBis2000 => ⟨4900, 6000, 6300⟩
  | .gstOhneAdresseBis10 => ⟨376, 463, 489⟩
  | .gstOhneAdresseBis100 => ⟨1300, 1600, 1700⟩
  | .gstMitAdresseBis10 => ⟨400, 492, 520⟩
  | .gstMitAdresseBis100 => ⟨1500, 1800, 1900⟩
  | .adresssucheBis10 => ⟨117, 144, 152⟩
  | .adresssucheBis100 => ⟨376, 463, 489⟩
  | .adresssucheBis1000 => ⟨3800, 4700, 5000⟩
  | .koerperschaft => ⟨177, 218, 230⟩

/-- Der Abfrageweg. -/
structure Weg where
  /-- Unmittelbar elektronisch über JustizOnline. -/
  justizOnline : Bool
  /-- Der Abfragende steht im B-Blatt der Einlage; bei Miteigentum ist die Abfrage auf den eigenen Namen eingeschränkt. -/
  eigeneEinlage : Bool
  deriving DecidableEq, Repr

/-- lit d und e mit Anm 16 (Adresssuche über JustizOnline frei) und 17 (eigene Einlage, ab 1. Oktober 2026).
    @key 10002667/art1p32/litd, art1p32/lite -/
def abfrage (a : Abfrage) (w : Weg) (anzahl : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else if w.justizOnline && (a == .adresssucheBis10 || a == .adresssucheBis100 || a == .adresssucheBis1000) then some 0
  else if w.justizOnline && w.eigeneEinlage && a == .vollabfrage && !(Datum.lt tag ⟨2026, 10, 1⟩) then some 0
  else ((abfragebetrag a).am tag).map (· * anzahl)

theorem ggg32_tp9_eigentuemer_abfrage_frei (n : Nat) :
    abfrage .vollabfrage ⟨true, true⟩ n ⟨2026, 10, 1⟩ = some 0 := rfl

example : abfrage .auszugHauptbuch ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 1500 := by decide
example : abfrage .auszugHauptbuch ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 1800 := by decide
example : abfrage .auszugHauptbuch ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 1900 := by decide
example : abfrage .vollabfrage ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 376 := by decide
example : abfrage .vollabfrage ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 463 := by decide
example : abfrage .vollabfrage ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 489 := by decide
example : abfrage .teilblatt ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 200 := by decide
example : abfrage .teilblatt ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 246 := by decide
example : abfrage .teilblatt ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 260 := by decide
example : abfrage .tagebuchzahl ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 47 := by decide
example : abfrage .tagebuchzahl ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 58 := by decide
example : abfrage .tagebuchzahl ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 61 := by decide
example : abfrage .urkunde ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 117 := by decide
example : abfrage .urkunde ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 144 := by decide
example : abfrage .urkunde ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 152 := by decide
example : abfrage .personenverzeichnis ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 188 := by decide
example : abfrage .personenverzeichnis ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 231 := by decide
example : abfrage .personenverzeichnis ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 244 := by decide
example : abfrage .historischFuenfJahre ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 188 := by decide
example : abfrage .historischFuenfJahre ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 231 := by decide
example : abfrage .historischFuenfJahre ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 244 := by decide
example : abfrage .historischUnbegrenzt ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 447 := by decide
example : abfrage .historischUnbegrenzt ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 550 := by decide
example : abfrage .historischUnbegrenzt ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 580 := by decide
example : abfrage .kgAenderungsdaten ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 47 := by decide
example : abfrage .kgAenderungsdaten ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 58 := by decide
example : abfrage .kgAenderungsdaten ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 61 := by decide
example : abfrage .tzZusatzinformation ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 188 := by decide
example : abfrage .tzZusatzinformation ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 231 := by decide
example : abfrage .tzZusatzinformation ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 244 := by decide
example : abfrage .kaufvertragssuche ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 188 := by decide
example : abfrage .kaufvertragssuche ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 231 := by decide
example : abfrage .kaufvertragssuche ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 244 := by decide
example : abfrage .liegenschaftsgruppe ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 188 := by decide
example : abfrage .liegenschaftsgruppe ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 231 := by decide
example : abfrage .liegenschaftsgruppe ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 244 := by decide
example : abfrage .dkmBis500 ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 376 := by decide
example : abfrage .dkmBis500 ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 463 := by decide
example : abfrage .dkmBis500 ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 489 := by decide
example : abfrage .dkmBis1000 ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 1300 := by decide
example : abfrage .dkmBis1000 ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 1600 := by decide
example : abfrage .dkmBis1000 ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 1700 := by decide
example : abfrage .dkmBis2000 ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 4900 := by decide
example : abfrage .dkmBis2000 ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 6000 := by decide
example : abfrage .dkmBis2000 ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 6300 := by decide
example : abfrage .gstOhneAdresseBis10 ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 376 := by decide
example : abfrage .gstOhneAdresseBis10 ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 463 := by decide
example : abfrage .gstOhneAdresseBis10 ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 489 := by decide
example : abfrage .gstOhneAdresseBis100 ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 1300 := by decide
example : abfrage .gstOhneAdresseBis100 ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 1600 := by decide
example : abfrage .gstOhneAdresseBis100 ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 1700 := by decide
example : abfrage .gstMitAdresseBis10 ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 400 := by decide
example : abfrage .gstMitAdresseBis10 ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 492 := by decide
example : abfrage .gstMitAdresseBis10 ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 520 := by decide
example : abfrage .gstMitAdresseBis100 ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 1500 := by decide
example : abfrage .gstMitAdresseBis100 ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 1800 := by decide
example : abfrage .gstMitAdresseBis100 ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 1900 := by decide
example : abfrage .adresssucheBis10 ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 117 := by decide
example : abfrage .adresssucheBis10 ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 144 := by decide
example : abfrage .adresssucheBis10 ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 152 := by decide
example : abfrage .adresssucheBis100 ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 376 := by decide
example : abfrage .adresssucheBis100 ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 463 := by decide
example : abfrage .adresssucheBis100 ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 489 := by decide
example : abfrage .adresssucheBis1000 ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 3800 := by decide
example : abfrage .adresssucheBis1000 ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 4700 := by decide
example : abfrage .adresssucheBis1000 ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 5000 := by decide
example : abfrage .koerperschaft ⟨false, false⟩ 1 ⟨2023, 8, 1⟩ = some 177 := by decide
example : abfrage .koerperschaft ⟨false, false⟩ 1 ⟨2025, 4, 1⟩ = some 218 := by decide
example : abfrage .koerperschaft ⟨false, false⟩ 1 ⟨2026, 12, 24⟩ = some 230 := by decide
example : abfrage .vollabfrage ⟨false, false⟩ 3 ⟨2026, 12, 24⟩ = some 1467 := by decide
example : abfrage .vollabfrage ⟨true, true⟩ 1 ⟨2026, 12, 24⟩ = some 0 := by decide
example : abfrage .vollabfrage ⟨true, true⟩ 1 ⟨2026, 9, 30⟩ = some 489 := by decide
example : abfrage .vollabfrage ⟨true, false⟩ 1 ⟨2026, 12, 24⟩ = some 489 := by decide
example : abfrage .vollabfrage ⟨false, true⟩ 1 ⟨2026, 12, 24⟩ = some 489 := by decide
example : abfrage .teilblatt ⟨true, true⟩ 1 ⟨2026, 12, 24⟩ = some 260 := by decide
example : abfrage .adresssucheBis10 ⟨true, false⟩ 1 ⟨2026, 12, 24⟩ = some 0 := by decide
example : abfrage .adresssucheBis100 ⟨true, false⟩ 1 ⟨2026, 12, 24⟩ = some 0 := by decide
example : abfrage .adresssucheBis1000 ⟨true, false⟩ 1 ⟨2026, 12, 24⟩ = some 0 := by decide
example : abfrage .dkmBis500 ⟨true, true⟩ 1 ⟨2026, 12, 24⟩ = some 489 := by decide
example : abfrage .vollabfrage ⟨false, false⟩ 1 ⟨2023, 7, 31⟩ = none := by decide
example : eingabengebuehr true false false ⟨2026, 12, 24⟩ = some 6100 := by decide
example : eingabengebuehr false false false ⟨2026, 12, 24⟩ = some 8500 := by decide
example : eingabengebuehr true false false ⟨2024, 1, 1⟩ = some 4700 := by decide
example : eingabengebuehr false false false ⟨2024, 1, 1⟩ = some 6600 := by decide
example : eingabengebuehr false false false ⟨2025, 4, 1⟩ = some 8100 := by decide
example : eingabengebuehr true true false ⟨2026, 12, 24⟩ = some 0 := by decide
example : eingabengebuehr true false true ⟨2026, 12, 24⟩ = some 0 := by decide
example : eingabengebuehr true false true ⟨2026, 7, 29⟩ = some 5800 := by decide
example : eingabengebuehr true false true ⟨2026, 7, 30⟩ = some 0 := by decide
example : eingabengebuehr true false false ⟨2023, 7, 31⟩ = none := by decide
example : vormerkung ⟨2026, 12, 24⟩ = some 10300 := by decide
example : vormerkung ⟨2024, 1, 1⟩ = some 7900 := by decide
example : vormerkung ⟨2025, 4, 1⟩ = some 9700 := by decide
example : gebuehrBeiBerichtigung true ⟨2026, 12, 24⟩ = false := by decide
example : gebuehrBeiBerichtigung true ⟨2026, 7, 31⟩ = true := by decide
example : gebuehrBeiBerichtigung true ⟨2026, 8, 1⟩ = false := by decide
example : gebuehrBeiBerichtigung false ⟨2026, 12, 24⟩ = true := by decide
example : nachAbbuchung 10000 true ⟨2026, 12, 24⟩ = some 7000 := by decide
example : nachAbbuchung 10000 false ⟨2026, 12, 24⟩ = some 10000 := by decide
example : nachAbbuchung 10000 true ⟨2024, 1, 1⟩ = some 7700 := by decide
example : nachAbbuchung 10000 true ⟨2025, 4, 1⟩ = some 7200 := by decide
example : hinterlegungsgebuehr true 100 = 0 := by decide
example : hinterlegungsgebuehr false 100 = 100 := by decide
example : gebuehrNachAnm12 (some .andereRechte) 9648 = 0 := by decide
example : gebuehrNachAnm12 none 9648 = 9648 := by decide

/-! ### Grenzfälle -/

example : eingabengebuehr true false false ⟨2023, 8, 1⟩ = some 4700 := by decide

end AustrianLawLean.GGG.TarifGrundbuch
