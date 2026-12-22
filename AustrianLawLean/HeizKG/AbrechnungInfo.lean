import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.HeizKG.Abrechnung
import AustrianLawLean.HeizKG.Uebergang

/-!
# Heizkosten: Verbrauchsinformationen, Abrechnungsübersicht, Belegsammlung, gleichgestellte Personen (§ 17 Abs 4 und 5, §§ 18, 19, 24b HeizKG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, HeizKG (Gesetzesnummer `10007277`): § 17 (`NOR40234276`), § 18 (`NOR40251314`), § 19 (`NOR40234278`), § 24b (`NOR40234288`). Verglichen wurden auch § 19 (`NOR40008289`) und § 3 Abs 2 am 1. Juni 2021: `pflichtUmfasstKosten` und die Belegsammlung rechnen ohne Periode dasselbe. Vorfassungen des § 18: am 1. Juni 2022 (`NOR40234277`, ohne die Erklärung der Methode in Z 6 und ohne Abs 1a) und am 1. Juni 2021 (`NOR12078890`).

Zitate:
* **§ 17 HeizKG:**
  * § 17 Abs 4: „Sind fernablesbare Zähler oder Heizkostenverteiler installiert, so sind den Abnehmern von den Abgebern innerhalb der Heiz- und Kühlperioden Verbrauchsinformationen auf Grundlage des tatsächlichen Verbrauchs oder der Ablesewerte von im Nutzungsobjekt befindlichen Heizkostenverteilern auf Verlangen oder wenn die Abnehmer sich für die Zustellung der Abrechnung auf elektronischem Wege entschieden haben mindestens vierteljährlich und ansonsten zweimal im Jahr bereitzustellen.“
  * § 17 Abs 5 Satz 1: „Sind fernablesbare Zähler oder Heizkostenverteiler installiert, so sind den Abnehmern von den Abgebern ab dem 1. Jänner 2022 innerhalb der Heiz- und Kühlperioden Verbrauchsinformationen auf Grundlage des tatsächlichen Verbrauchs oder der Ablesewerte von Heizkostenverteilern mindestens monatlich bereitzustellen.“
  * § 17 Abs 5 Satz 2: „Diese Informationen können auch über das Internet zur Verfügung gestellt und so oft aktualisiert werden, wie es die eingesetzten Messgeräte und Messsysteme zulassen.“
* **§ 18 HeizKG:**
  * § 18 Abs 1 Satz 1: „Jedem Abnehmer ist eine Information zu übersenden, die in übersichtlicher Form mindestens zu enthalten hat:“
  * § 18 Abs 1 Z 1: „den Beginn und das Ende der Abrechnungsperiode,“
  * § 18 Abs 1 Z 1a: „die geltenden tatsächlichen Preise der Energieträger bis zum Stichtag des Zeitpunktes der Ablesung, bei Energieträgern mit Bevorratung die tatsächlich gezahlten Preise,“
  * § 18 Abs 1 Z 1b: „Informationen über den eingesetzten Brennstoffmix und die damit verbundenen jährlichen Mengen an Treibhausgasemissionen, jedoch nur bei Lieferungen aus Fernwärmesystemen mit einer thermischen Gesamtnennleistung über 20 MW pro einzelner Versorgungsanlage, und eine Erläuterung der erhobenen Steuern, Abgaben und Zolltarife,“
  * § 18 Abs 1 Z 1c: „die Mengen der Energieträger,“
  * § 18 Abs 1 Z 2: „die für das gesamte Gebäude (für die wirtschaftliche Einheit) zu verrechnenden Versorgungskosten summenmäßig, getrennt nach Energiekosten und sonstigen Kosten des Betriebes,“
  * § 18 Abs 1 Z 3: „die versorgbare Gesamtnutzfläche des Gebäudes (der wirtschaftlichen Einheit),“
  * § 18 Abs 1 Z 4: „den ermittelten Gesamtverbrauch für das Gebäude (für die wirtschaftliche Einheit),“
  * § 18 Abs 1 Z 5: „die versorgbare Nutzfläche des jeweiligen Nutzungsobjekts,“
  * § 18 Abs 1 Z 6: „die für das jeweilige Nutzungsobjekt ermittelten Verbrauchsanteile samt Erklärung über die zugrundeliegende Ermittlungs- und Berechnungsmethode und deren Kosten, […] den Vergleich der gegenwärtigen für das jeweilige Nutzungsobjekt ermittelten Verbrauchsanteile mit seinem Energieverbrauch im gleichen Zeitraum der vorhergegangen Abrechnungsperiode, vorzugsweise in grafischer Form, mit einer dem Stand der Technik entsprechenden klimabezogenen Korrektur für die Wärmeversorgung,“
  * § 18 Abs 1 Z 7: „das Verhältnis zwischen den nach Verbrauchsanteilen und den nach versorgbarer Nutzfläche zu tragenden Energiekosten,“
  * § 18 Abs 1 Z 8: „den auf das jeweilige Nutzungsobjekt entfallenden betragsmäßigen Anteil an den Energiekosten und - bei Abgebern im Sinne des § 4 Abs. 2 zumindest gemäß § 2 Z 10 aufgeschlüsselten - sonstigen Kosten des Betriebes,“
  * § 18 Abs 1 Z 9: „die für dieses Nutzungsobjekt während der Abrechnungsperiode geleisteten Vorauszahlungen,“
  * § 18 Abs 1 Z 10: „den sich daraus ergebenden Überschuß oder Fehlbetrag,“
  * § 18 Abs 1 Z 11: „den Ort und den Zeitraum (Beginn und Ende), an bzw. zu dem in die Abrechnung und die Belegsammlung Einsicht genommen werden kann,“
  * § 18 Abs 1 Z 12: „einen ausdrücklichen Hinweis auf die Folgen der Abrechnung (§§ 21 bis 24),“
  * § 18 Abs 1 Z 13: „Kontaktinformationen, darunter Internetadressen, von Verbraucherorganisationen, Energieagenturen oder ähnlichen Einrichtungen, bei denen Informationen über angebotene Maßnahmen zur Energieeffizienzverbesserung, Endnutzer-Vergleichsprofile und objektive technische Spezifikationen für energiebetriebene Geräte eingeholt werden können,“
  * § 18 Abs 1 Z 14: „Informationen über damit verbundene Beschwerdeverfahren, Dienste von Bürgerbeauftragten oder alternative Streitbeilegungsverfahren,“
  * § 18 Abs 1 Z 15 Satz 1: „Vergleiche mit dem durch Vergleichstests ermittelten Durchschnittsabnehmer derselben Nutzerkategorie derselben Liegenschaft.“
  * § 18 Abs 1 Z 15 Satz 2: „Im Fall elektronischer Rechnungen kann ein solcher Vergleich alternativ online bereitgestellt und in der Rechnung entsprechend darauf verwiesen werden.“
  * § 18 Abs 1a: „Die Informationen über die Abrechnungen gemäß Abs. 1 und – soweit verfügbar – die historischen Verbrauchs- oder Ablesewerte sind auf Anweisung des Abnehmers kostenlos an einen von ihm genannten Dritten zu übersenden.“
  * § 18 Abs 2 Satz 1: „Einem Abnehmer, der sein Benützungsrecht am Nutzungsobjekt nicht selbst ausübt und dem Abgeber einen inländischen Wohnsitz oder gewöhnlichen Aufenthalt oder einen Zustellungsbevollmächtigten im Inland bekanntgegeben hat, ist die Information über die Abrechnung an die angegebene Anschrift zu übersenden.“
  * § 18 Abs 2 Satz 2: „Unterlässt der Abnehmer diese Bekanntgabe, so genügt für eine gehörige Rechnungslegung ihm gegenüber die Zusendung der Information über die Abrechnung an die Anschrift des Nutzungsobjekts.“
  * § 18 Abs 3: „Ein Wohnungseigentümer, der sein Benützungsrecht am Nutzungsobjekt nicht selbst ausübt, sondern dieses vermietet hat, hat dem Mieter eine Ausfertigung (Abschrift, Ablichtung) der Information über die Abrechnung zu übermitteln, es sei denn, der Abgeber ist gegenüber dem Mieter zur Übermittlung einer solchen Information verpflichtet (§ 24b).“
  * § 18 Abs 4: „Die Kosten der Abrechnungsinformationen und Verbrauchsinformationen über den individuellen Verbrauch von Wärme, Kälte und Warmwasser sind auf nichtkommerzieller Grundlage (Selbstkostenpreis) als sonstige Kosten des Betriebes gemäß § 2 Z 10 aufzuteilen.“
  * § 18 Abs 5: „Die Abnehmer haben die Abrechnungsinformationen und Verbrauchsinformationen kostenfrei – auch auf elektronischem Weg – zu erhalten, und ihnen ist in geeigneter Weise ein kostenfreier Zugang zu ihren Verbrauchsdaten zu gewähren.“
* **§ 19 HeizKG:**
  * § 19 Abs 1: „Der Abgeber hat die der Abrechnung zugrunde liegenden Belege in übersichtlicher und nachprüfbarer Weise so zu sammeln, daß sie den Kostengruppen (§ 18 Abs. 1 Z 2) eindeutig zugeordnet werden können; im Fall von Belegen auf Datenträgern sind Ausdrucke der Belege anzufertigen.“
  * § 19 Abs 2: „Der Belegsammlung ist eine Liste aller Versorgungskosten sowie eine Darstellung jener Rechenschritte, die zur Ermittlung der im § 18 Abs. 1 Z 8 angeführten betragsmäßigen Anteile vorgenommen worden sind, voranzustellen.“
  * § 19 Abs 3 Satz 1: „Die Abrechnung samt der Belegsammlung ist an einer geeigneten Stelle zur Einsicht durch die Abnehmer aufzulegen.“
  * § 19 Abs 3 Satz 2: „Der Zeitraum für die Einsicht muß mindestens vier Wochen betragen.“
  * § 19 Abs 3 Sätze 3 und 4: „Auf Verlangen eines Abnehmers […] sind von den Belegen sowie der Gesamtaufstellung (Abs. 2) auf seine Kosten Abschriften, Ablichtungen oder weitere Ausdrucke für ihn anzufertigen.“
* **§ 24b HeizKG:**
  * § 24b Abs 1 Satz 1: „Für den Anwendungsbereich des III.“
  * § 24b Abs 1 Satz 2: „Abschnitts (Abrechnung) sind den Abnehmern die Mieter, Pächter und Fruchtnießer von im Wohnungseigentum stehenden Nutzungsobjekten gleichgestellt, wenn sie“
  * § 24b Abs 1 Z 1: „mit dem Abgeber in einem Vertragsverhältnis stehen oder“
  * § 24b Abs 1 Z 2: „auf Grund einer Vereinbarung mit dem Wohnungseigentümer die Versorgungskosten zu tragen haben, die sich aus der Abrechnung für das Nutzungsobjekt ergeben.“
  * § 24b Abs 2: „In den in Abs. 1 Z 2 genannten Fällen bestehen die Verständigungspflichten des Abgebers (§ 17 Abs. 4 und 5, § 18 Abs. 1, § 22 Abs. 1) gegenüber der gleichgestellten Person aber nur dann, wenn der Abgeber über den Mieter, Pächter oder Fruchtnießer in Kenntnis gesetzt wurde.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, je § erste zehn Treffer: § 17 (4 Treffer), § 18 (1), § 19 (1), § 24b (0). Die Treffer zu §§ 17 bis 19 (RS0111294, RS0111295, RS0107091, RS0116552) betreffen den Adressaten des Abrechnungsanspruchs und das Verfahren; sie stehen in `HeizKG.Abrechnung` und `HeizKG.Verfahren`. Zum Inhalt der Abrechnungsübersicht und der Belegsammlung nichts Eigenes gefunden. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen:**
* § 18 Abs 1 Z 1b: Ob ‚jedoch nur bei Lieferungen aus Fernwärmesystemen … über 20 MW‘ auch die Erläuterung der Steuern, Abgaben und Zolltarife einschränkt, sagt die Satzstellung nicht sicher. Das Modell gibt für die Erläuterung außerhalb solcher Systeme `offen`.
* § 18 Abs 4 gegen Abs 5: Die Kosten der Informationen werden als sonstige Betriebskosten aufgeteilt, die Abnehmer erhalten die Informationen ‚kostenfrei‘. Das Modell liest Abs 5 als Verbot eines gesonderten Entgelts.
* § 17 Abs 4 gegen Abs 5: Abs 5 verlangt ab 2022 monatliche Information und lässt Abs 4 (viertel- oder halbjährlich) stehen; das Modell gibt die höhere Häufigkeit.

## Befunde

* **Monatlich seit 2022 (`haeufigkeit_beispiele`):** Bei fernablesbaren Geräten in der Heiz- oder Kühlperiode mindestens zwölfmal im Jahr.
* **Methode erst seit 23. März 2023 (`pflicht_beispiele`):** Die Erklärung der Ermittlungs- und Berechnungsmethode und deren Kosten und die Übersendung an Dritte sind erst seit BGBl. I Nr. 22/2023 verlangt.
* **Gleichgestellte ohne Vertrag (`verstaendigung_beispiele`):** Wer nur die Kosten nach Vereinbarung mit dem Wohnungseigentümer trägt, ist nur zu verständigen, wenn der Abgeber von ihm weiß.

**Annahmen:** (1) Für die Informationspflichten gilt die neue Fassung bei Perioden ab dem 5. Juni 2021 (`HeizKG.Uebergang.abrechnungsrecht`; ohne sicher geltende Fassung keine Aussage); der Stand des § 18 Abs 1 Z 6 und Abs 1a richtet sich nach dem Tag der Übersendung. (2) Die Häufigkeit der Verbrauchsinformationen wird als Zahl je Jahr verstanden.

**Mutation** (`tools/mutiere.py`, 22. Dezember 2026, Stand nach der Behebung der Review-Befunde): geänderte Definitionen 65 gültige Mutanten, alle getötet.

## Nicht modelliert

* @nicht-modelliert p3/abs2/satz1, p3/abs2/z1: Einleitung und die Abrechnung nach den vertraglich vereinbarten oder
  behördlich festgesetzten Preisen; die Preise sind Eingaben, ihre Angabe verlangt § 18 Abs 1 Z 2.
* @nicht-modelliert p19/abs3/satz5-6: RIS-Anmerkung zu den ersetzten Wörtern, keine Rechtsregel.
* Die Darstellung in übersichtlicher Form und die Grafik selbst (§ 18 Abs 1 Satz 1, Z 6), die Sammlung der Belege im Einzelnen und die klimabezogene Korrektur.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 17 Abs 4 und 5, §§ 18, 19, 24b HeizKG (Verbrauchsinformationen, Abrechnungsübersicht) | `haeufigkeit_beispiele`, `pflicht_beispiele`, `verstaendigung_beispiele`, `zustelladresse_beispiele`

namespace AustrianLawLean.HeizKG.AbrechnungInfo

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HeizKG.Uebergang (abrechnungsrecht inkrafttreten2023 inkrafttreten2021)

/-! ## Verbrauchsinformationen (§ 17 Abs 4 und 5) -/

/-- § 17 Abs 4 und 5: Wie oft im Jahr Verbrauchsinformationen mindestens bereitzustellen sind. `none`: Die Absätze
    verlangen nichts (keine fernablesbaren Geräte, außerhalb der Heiz- und Kühlperioden, Stichtag vor dem
    5. Juni 2021).

    @key p17/abs4, p17/abs5/satz1 -/
def informationenJeJahr (stichtag : Datum) (fernablesbar inHeizOderKuehlperiode verlangenOderElektronisch : Bool) :
    Option Nat :=
  if !fernablesbar || !inHeizOderKuehlperiode then none
  else if Datum.le ⟨2022, 1, 1⟩ stichtag then some 12
  else if Datum.le inkrafttreten2021 stichtag then some (if verlangenOderElektronisch then 4 else 2)
  else none

/-- Stichtage beidseitig: 31. Dezember 2021 und 1. Jänner 2022, 4. und 5. Juni 2021. -/
theorem haeufigkeit_beispiele :
    informationenJeJahr ⟨2022, 1, 1⟩ true true false = some 12 ∧
    informationenJeJahr ⟨2021, 12, 31⟩ true true true = some 4 ∧
    informationenJeJahr ⟨2021, 12, 31⟩ true true false = some 2 ∧
    informationenJeJahr ⟨2021, 6, 5⟩ true true false = some 2 ∧
    informationenJeJahr ⟨2021, 6, 4⟩ true true true = none ∧
    informationenJeJahr ⟨2025, 1, 1⟩ false true true = none ∧
    informationenJeJahr ⟨2025, 1, 1⟩ true false true = none := by decide

/-- § 17 Abs 5 Satz 2: Die Informationen dürfen auch über das Internet bereitgestellt werden. `none`: Der Satz sagt
    nichts (anderer Weg oder vor dem 5. Juni 2021).

    @key p17/abs5/satz2 -/
def internetWegZulaessig (stichtag : Datum) (ueberInternet : Bool) : Option Bool :=
  if ueberInternet && Datum.le inkrafttreten2021 stichtag then some true else none

/-- Internet ja, anderes nicht geregelt. -/
theorem internet_beispiele :
    internetWegZulaessig ⟨2025, 1, 1⟩ true = some true ∧ internetWegZulaessig ⟨2025, 1, 1⟩ false = none ∧
    internetWegZulaessig ⟨2021, 6, 4⟩ true = none := by decide

/-- Schon am Tag des Inkrafttretens ist der Weg über das Internet zulässig. -/
theorem internet_stichtag : internetWegZulaessig ⟨2021, 6, 5⟩ true = some true := by decide

/-! ## Abrechnungsübersicht (§ 18 Abs 1) -/

/-- Die Angaben nach § 18 Abs 1 (Z 1 bis 15; Z 1b und Z 6 sind geteilt). -/
inductive Angabe where
  | periode
  | preise
  | brennstoffmix
  | abgabenErlaeuterung
  | mengen
  | kostensummen
  | gesamtflaeche
  | gesamtverbrauch
  | nutzflaeche
  | verbrauchsanteile
  | methode
  | vorperiodenVergleich
  | verhaeltnis
  | anteil
  | vorauszahlungen
  | saldo
  | einsicht
  | folgenHinweis
  | kontakte
  | beschwerde
  | durchschnittVergleich
  deriving DecidableEq, Repr

/-- Alle Angaben in der Reihenfolge des Gesetzes. -/
def alleAngaben : List Angabe :=
  [.periode, .preise, .brennstoffmix, .abgabenErlaeuterung, .mengen, .kostensummen, .gesamtflaeche, .gesamtverbrauch,
   .nutzflaeche, .verbrauchsanteile, .methode, .vorperiodenVergleich, .verhaeltnis, .anteil, .vorauszahlungen, .saldo,
   .einsicht, .folgenHinweis, .kontakte, .beschwerde, .durchschnittVergleich]

/-- Die Liste führt jede Angabe des § 18 Abs 1: Keine fehlt. -/
theorem alle_angaben_vollzaehlig (a : Angabe) : a ∈ alleAngaben := by cases a <;> decide

/-- § 18 Abs 1: Muss die Information die Angabe enthalten? `fernwaerme20MW`: Lieferung aus einem Fernwärmesystem mit
    thermischer Gesamtnennleistung über 20 MW pro Versorgungsanlage (Z 1b „jedoch nur“). Die Methode (Z 6) ist seit
    23. März 2023 verlangt (Tag der Übersendung). Gilt die neue Fassung nicht sicher, `offen`.

    @key p18/abs1/satz1, p18/abs1/z1, p18/abs1/z1a, p18/abs1/z1b, p18/abs1/z1c, p18/abs1/z2, p18/abs1/z3, p18/abs1/z4, p18/abs1/z5, p18/abs1/z6, p18/abs1/z7, p18/abs1/z9, p18/abs1/z10, p18/abs1/z11, p18/abs1/z12, p18/abs1/z13, p18/abs1/z14 -/
def angabePflicht (periodenBeginn periodenEnde uebersendung : Datum) (fernwaerme20MW : Bool) (a : Angabe) : Wertung :=
  if abrechnungsrecht periodenBeginn periodenEnde ≠ .geltend then .offen
  else match a with
    | .brennstoffmix => if fernwaerme20MW then .ja else .nein
    | .abgabenErlaeuterung => if fernwaerme20MW then .ja else .offen
    | .methode => if Datum.le inkrafttreten2023 uebersendung then .ja else .nein
    | _ => .ja

/-- Fernwärme, Methode (22. und 23. März 2023), ältere Periode. -/
theorem pflicht_beispiele :
    angabePflicht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ true .brennstoffmix = .ja ∧
    angabePflicht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ false .brennstoffmix = .nein ∧
    angabePflicht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ true .abgabenErlaeuterung = .ja ∧
    angabePflicht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ false .abgabenErlaeuterung = .offen ∧
    angabePflicht ⟨2022, 1, 1⟩ ⟨2022, 12, 31⟩ ⟨2023, 3, 22⟩ false .methode = .nein ∧
    angabePflicht ⟨2022, 1, 1⟩ ⟨2022, 12, 31⟩ ⟨2023, 3, 23⟩ false .methode = .ja ∧
    angabePflicht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ false .saldo = .ja ∧
    angabePflicht ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ ⟨2021, 3, 1⟩ false .saldo = .offen := by decide

/-- Ist die Information vollständig? `nein`, wenn eine sicher verlangte Angabe fehlt; sonst `offen`, wenn eine
    Angabe fehlt, bei der offen ist, ob sie verlangt ist. -/
def vollstaendig (periodenBeginn periodenEnde uebersendung : Datum) (fernwaerme20MW : Bool) (enthalten : List Angabe) :
    Wertung :=
  if alleAngaben.any (fun a => !enthalten.contains a &&
      angabePflicht periodenBeginn periodenEnde uebersendung fernwaerme20MW a == .ja) then .nein
  else if alleAngaben.any (fun a => !enthalten.contains a &&
      angabePflicht periodenBeginn periodenEnde uebersendung fernwaerme20MW a == .offen) then .offen
  else .ja

/-- Alle Angaben: ja; ohne den Saldo: nein; ohne die Abgabenerläuterung außerhalb der Fernwärme: offen. -/
theorem vollstaendig_beispiele :
    vollstaendig ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ false alleAngaben = .ja ∧
    vollstaendig ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ false (alleAngaben.erase .saldo) = .nein ∧
    vollstaendig ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ false (alleAngaben.erase .brennstoffmix) = .ja ∧
    vollstaendig ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ false (alleAngaben.erase .abgabenErlaeuterung) = .offen := by
  decide

/-- Welche Preise Z 1a verlangt. -/
inductive Preisart where
  /-- Die geltenden tatsächlichen Preise bis zum Stichtag der Ablesung. -/
  | geltendBisStichtag
  /-- Bei Bevorratung die tatsächlich gezahlten Preise. -/
  | tatsaechlichGezahlt
  deriving DecidableEq, Repr

/-- § 18 Abs 1 Z 1a. `none`: keine sicher geltende Fassung (die Vorfassung `NOR12078890` verlangt keine Preise).

    @key p18/abs1/z1a -/
def preisart (periodenBeginn periodenEnde : Datum) (bevorratung : Bool) : Option Preisart :=
  if abrechnungsrecht periodenBeginn periodenEnde ≠ .geltend then none
  else some (if bevorratung then .tatsaechlichGezahlt else .geltendBisStichtag)

/-- § 18 Abs 1 Z 8: Sonstige Betriebskosten sind bei Abgebern nach § 4 Abs 2 zumindest nach § 2 Z 10
    aufgeschlüsselt anzugeben; für andere Abgeber sagt Z 8 nichts dazu (`none`), und ohne sicher geltende Fassung auch
    nicht (die Vorfassung verlangt keine Aufschlüsselung).

    @key p18/abs1/z8 -/
def aufschluesselungVerlangt (periodenBeginn periodenEnde : Datum) (versorger4Abs2 : Bool) : Option Bool :=
  if versorger4Abs2 && abrechnungsrecht periodenBeginn periodenEnde == .geltend then some true else none

/-- § 18 Abs 1 Z 15: Der Vergleich mit dem Durchschnittsabnehmer steht in der Information oder, bei elektronischer
    Rechnung, online mit Verweis in der Rechnung. `none`: keine sicher geltende Fassung (die Vorfassung kennt Z 15
    nicht).

    @key p18/abs1/z15/satz1-2 -/
def durchschnittsVergleichErfuellt (periodenBeginn periodenEnde : Datum)
    (inInformation elektronischeRechnung online verwiesen : Bool) : Option Bool :=
  if abrechnungsrecht periodenBeginn periodenEnde ≠ .geltend then none
  else some (inInformation || (elektronischeRechnung && online && verwiesen))

/-- Preise, Aufschlüsselung und Vergleich in allen Varianten, dazu eine alte Periode. -/
theorem uebersicht_einzelfragen :
    let v (a b c d : Bool) := durchschnittsVergleichErfuellt ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ a b c d
    preisart ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true = some .tatsaechlichGezahlt ∧
    preisart ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false = some .geltendBisStichtag ∧
    preisart ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ true = none ∧
    aufschluesselungVerlangt ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true = some true ∧
    aufschluesselungVerlangt ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false = none ∧
    aufschluesselungVerlangt ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ true = none ∧
    aufschluesselungVerlangt ⟨2021, 1, 1⟩ ⟨2021, 12, 31⟩ true = none ∧
    v true false false false = some true ∧ v false true true true = some true ∧ v false false true true = some false ∧
    v false true false true = some false ∧ v false true true false = some false ∧
    durchschnittsVergleichErfuellt ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ true true true true = none := by decide

/-! ## Übersendung und Weitergabe (§ 18 Abs 1a bis 5) -/

/-- Was einem Dritten zu übersenden ist. -/
structure Drittuebermittlung where
  /-- Auch die historischen Verbrauchs- oder Ablesewerte („soweit verfügbar“). -/
  historischeWerte : Bool
  /-- Entgelt in Cent. -/
  kosten : Nat
  deriving DecidableEq, Repr

/-- § 18 Abs 1a: Auf Anweisung des Abnehmers kostenlos an den genannten Dritten. `none`: keine Anweisung oder vor dem
    23. März 2023.

    @key p18/abs1a -/
def drittuebermittlung (stichtag : Datum) (anweisung historischeVerfuegbar : Bool) : Option Drittuebermittlung :=
  if anweisung && Datum.le inkrafttreten2023 stichtag then some ⟨historischeVerfuegbar, 0⟩ else none

/-- Stichtag beidseitig; ohne Anweisung nichts; historische Werte nur, wenn verfügbar. -/
theorem dritt_beispiele :
    drittuebermittlung ⟨2023, 3, 23⟩ true true = some ⟨true, 0⟩ ∧
    drittuebermittlung ⟨2023, 3, 23⟩ true false = some ⟨false, 0⟩ ∧
    drittuebermittlung ⟨2023, 3, 22⟩ true true = none ∧ drittuebermittlung ⟨2025, 1, 1⟩ false true = none := by decide

/-- § 18 Abs 2: Wer sein Benützungsrecht nicht selbst ausübt, bekommt die Information an die bekanntgegebene
    Inlandsanschrift; ohne Bekanntgabe genügt das Nutzungsobjekt. `none`: Der Abnehmer nutzt selbst (Abs 2 sagt
    nichts). Die Vorfassung (`NOR12078890`) hat verglichen dieselbe Regel, deshalb ohne Periode.

    @key p18/abs2/satz1-2 -/
def zustelladresse (nutztSelbst : Bool) (bekanntgegebeneInlandsanschrift : Option String) (nutzungsobjekt : String) :
    Option String :=
  if nutztSelbst then none else some (bekanntgegebeneInlandsanschrift.getD nutzungsobjekt)

/-- Mit und ohne Bekanntgabe, Selbstnutzer. -/
theorem zustelladresse_beispiele :
    zustelladresse false (some "Wien") "Tür 3" = some "Wien" ∧ zustelladresse false none "Tür 3" = some "Tür 3" ∧
    zustelladresse true (some "Wien") "Tür 3" = none := by decide

/-! ## Gleichgestellte Personen (§ 24b) -/

/-- § 24b Abs 1: Mieter, Pächter und Fruchtnießer eines im Wohnungseigentum stehenden Objekts sind im III. Abschnitt den
    Abnehmern gleichgestellt, wenn sie mit dem Abgeber im Vertrag stehen oder auf Grund einer Vereinbarung mit dem
    Wohnungseigentümer die Versorgungskosten tragen. § 24b gibt es erst seit 5. Juni 2021: für frühere Perioden
    `some false`; offen, welche Fassung gilt: `none`.

    @key p24b/abs1/satz1-2, p24b/abs1/z1, p24b/abs1/z2 -/
def gleichgestellt (periodenBeginn periodenEnde : Datum)
    (mieterPaechterFruchtniesser imWohnungseigentum vertragMitAbgeber kostentragungVereinbart : Bool) : Option Bool :=
  match abrechnungsrecht periodenBeginn periodenEnde with
  | .geltend => some (mieterPaechterFruchtniesser && imWohnungseigentum && (vertragMitAbgeber || kostentragungVereinbart))
  | .vorfassung => some false
  | .offen => none

/-- Jede Voraussetzung ist nötig; jeder der beiden Wege genügt; vor dem 5. Juni 2021 niemand, bei offener Fassung
    keine Aussage. -/
theorem gleichgestellt_beispiele :
    let g (a b c d : Bool) := gleichgestellt ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ a b c d
    g true true true false = some true ∧ g true true false true = some true ∧ g true true false false = some false ∧
    g false true true true = some false ∧ g true false true true = some false ∧
    gleichgestellt ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ true true true true = some false ∧
    gleichgestellt ⟨2021, 1, 1⟩ ⟨2021, 12, 31⟩ true true true true = none := by decide

/-- § 24b Abs 2: Die Verständigungspflichten (§ 17 Abs 4 und 5, § 18 Abs 1, § 22 Abs 1) bestehen gegenüber der nur
    nach Z 2 gleichgestellten Person nur, wenn der Abgeber in Kenntnis gesetzt wurde. `none`: nicht (sicher)
    gleichgestellt.

    @key p24b/abs2 -/
def verstaendigungspflicht (periodenBeginn periodenEnde : Datum)
    (mieterPaechterFruchtniesser imWohnungseigentum vertragMitAbgeber kostentragungVereinbart abgeberKennt : Bool) :
    Option Bool :=
  if gleichgestellt periodenBeginn periodenEnde mieterPaechterFruchtniesser imWohnungseigentum vertragMitAbgeber
      kostentragungVereinbart = some true then
    some (vertragMitAbgeber || abgeberKennt)
  else none

/-- Mit Vertrag immer, ohne Vertrag nur bei Kenntnis, nicht gleichgestellt keine Aussage. -/
theorem verstaendigung_beispiele :
    let p (a b c d e : Bool) := verstaendigungspflicht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ a b c d e
    p true true true false false = some true ∧ p true true false true false = some false ∧
    p true true false true true = some true ∧ p true true false false true = none ∧
    verstaendigungspflicht ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ true true true false true = none := by decide

/-- § 18 Abs 3: Ein Wohnungseigentümer, der vermietet hat, hat dem Mieter eine Ausfertigung zu übermitteln, außer der
    Abgeber ist gegenüber dem Mieter verpflichtet (§ 24b). `abgeberPflicht` ist das Ergebnis von
    `verstaendigungspflicht`. `none`: nicht vermietet, oder keine sicher geltende Fassung (die Vorfassung
    `NOR12078890` verlangte nur auf Verlangen binnen einem Monat Einsicht oder Ausfertigung, ohne Ausnahme; das rechnet
    die Funktion nicht).

    @key p18/abs3 -/
def eigentuemerMussUebermitteln (periodenBeginn periodenEnde : Datum) (wohnungseigentuemerHatVermietet : Bool)
    (abgeberPflicht : Option Bool) : Option Bool :=
  if wohnungseigentuemerHatVermietet && abrechnungsrecht periodenBeginn periodenEnde == .geltend then
    some (abgeberPflicht != some true)
  else none

/-- Ist der Abgeber verpflichtet, entfällt die Pflicht des Eigentümers. -/
theorem eigentuemer_beispiele :
    let e := eigentuemerMussUebermitteln ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩
    e true (verstaendigungspflicht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true true true false false) = some false ∧
    e true (verstaendigungspflicht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true true false true false) = some true ∧
    e true none = some true ∧ e false none = none ∧
    eigentuemerMussUebermitteln ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ true none = none ∧
    eigentuemerMussUebermitteln ⟨2021, 1, 1⟩ ⟨2021, 12, 31⟩ true none = none := by decide

/-- § 18 Abs 4: Die Informationskosten sind zum Selbstkostenpreis als sonstige Kosten des Betriebes aufzuteilen: der
    Teil bis zu den Selbstkosten (erster Wert) und der Teil darüber, für den Abs 4 keine Grundlage gibt (zweiter).
    `none`: keine sicher geltende Fassung (Abs 4 gibt es erst seit 5. Juni 2021).

    @key p18/abs4 -/
def informationskostenTeile (periodenBeginn periodenEnde : Datum) (angesetzt selbstkosten : Nat) : Option (Nat × Nat) :=
  if abrechnungsrecht periodenBeginn periodenEnde ≠ .geltend then none
  else some (min angesetzt selbstkosten, angesetzt - min angesetzt selbstkosten)

/-- Unter, genau und über den Selbstkosten. -/
theorem informationskosten_beispiele :
    let t := informationskostenTeile ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩
    t 90 100 = some (90, 0) ∧ t 100 100 = some (100, 0) ∧ t 130 100 = some (100, 30) ∧
    informationskostenTeile ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ 130 100 = none := by decide

/-- § 18 Abs 5: Die Abnehmer erhalten die Informationen kostenfrei (auch elektronisch) und einen kostenfreien Zugang zu
    ihren Verbrauchsdaten: ein gesondertes Entgelt ist unzulässig. `none`: keine sicher geltende Fassung (Abs 5 gibt es
    erst seit 5. Juni 2021).

    @key p18/abs5 -/
def gesondertesEntgeltZulaessig (periodenBeginn periodenEnde : Datum) (cent : Nat) : Option Bool :=
  if abrechnungsrecht periodenBeginn periodenEnde ≠ .geltend then none else some (cent == 0)

/-- Kein Entgelt ja, ein Cent nicht. -/
theorem entgelt_beispiele :
    gesondertesEntgeltZulaessig ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ 0 = some true ∧
    gesondertesEntgeltZulaessig ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ 1 = some false ∧
    gesondertesEntgeltZulaessig ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ 1 = none := by decide

/-! ## Belege (§ 19) -/

/-- § 3 Abs 2 Z 2: Bei der Versorgung nach § 4 Abs 2 beziehen sich Einsicht (§ 19), Durchsetzung (§ 20) und
    Abrechnungsübersicht (§ 18 Abs 1) nur auf die Kosten, die das Gebäude (die wirtschaftliche Einheit) betreffen.

    @key p3/abs2/z2 -/
def pflichtUmfasstKosten (versorgungNach4Abs2 betreffenDasGebaeude : Bool) : Bool :=
  !versorgungNach4Abs2 || betreffenDasGebaeude

/-- Fremde Kosten des Wärmelieferanten fallen nur bei der Versorgung nach § 4 Abs 2 heraus; in den anderen Fällen
    schränkt § 3 Abs 2 nichts ein. -/
theorem lieferung_beispiele :
    pflichtUmfasstKosten true false = false ∧ pflichtUmfasstKosten true true = true ∧
    pflichtUmfasstKosten false false = true := by
  decide

/-- § 19 Abs 1: Die Belege sind übersichtlich und nachprüfbar (Wertung), den Kostengruppen eindeutig zuordenbar und,
    bei Datenträgern, ausgedruckt zu sammeln.

    @key p19/abs1 -/
def belegsammlungOrdnungsgemaess (uebersichtlichNachpruefbar : Wertung) (zuordenbar datentraeger ausdrucke : Bool) : Wertung :=
  if !zuordenbar || (datentraeger && !ausdrucke) then .nein else uebersichtlichNachpruefbar

/-- Zuordnung und Ausdrucke sind notwendig. -/
theorem belege_beispiele :
    belegsammlungOrdnungsgemaess .ja true false false = .ja ∧ belegsammlungOrdnungsgemaess .ja true true false = .nein ∧
    belegsammlungOrdnungsgemaess .ja true true true = .ja ∧ belegsammlungOrdnungsgemaess .ja false false false = .nein ∧
    belegsammlungOrdnungsgemaess .offen true false false = .offen := by decide

/-- § 19 Abs 2: Vorangestellt sein müssen die Kostenliste und die Rechenschritte zu den Anteilen nach § 18 Abs 1 Z 8.

    @key p19/abs2 -/
def belegsammlungVorspannVollstaendig (kostenlisteVoran rechenschritteVoran : Bool) : Bool :=
  kostenlisteVoran && rechenschritteVoran

/-- § 19 Abs 3: Die Auflage an geeigneter Stelle (Wertung) mindestens vier Wochen (`Abrechnung.auflageAusreichend`).

    @key p19/abs3/satz1 -/
def auflageOrdnungsgemaess (stelleGeeignet : Wertung) (tage : Nat) : Wertung :=
  if Abrechnung.auflageAusreichend tage then stelleGeeignet else .nein

/-- Wer die Kosten von Abschriften trägt. -/
inductive Kostentraeger where
  | abnehmer
  deriving DecidableEq, Repr

/-- § 19 Abs 3 Satz 3 und 4: Auf Verlangen sind Abschriften, Ablichtungen oder Ausdrucke auf Kosten des Abnehmers
    anzufertigen. `none`: kein Verlangen.

    @key p19/abs3/satz3-4 -/
def abschriftenKosten (verlangt : Bool) : Option Kostentraeger := if verlangt then some .abnehmer else none

/-- Vorspann, Auflage (27 und 28 Tage) und Abschriften. -/
theorem belege_auflage_beispiele :
    belegsammlungVorspannVollstaendig true true = true ∧ belegsammlungVorspannVollstaendig true false = false ∧
    belegsammlungVorspannVollstaendig false true = false ∧ auflageOrdnungsgemaess .ja 28 = .ja ∧
    auflageOrdnungsgemaess .ja 27 = .nein ∧ auflageOrdnungsgemaess .offen 28 = .offen ∧
    abschriftenKosten true = some .abnehmer ∧ abschriftenKosten false = none := by decide

end AustrianLawLean.HeizKG.AbrechnungInfo
