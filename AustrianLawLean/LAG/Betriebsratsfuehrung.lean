import AustrianLawLean.ArbVG.Geschaeftsfuehrung66
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Konstituierung und Geschäftsführung des Betriebsrates (§§ 311 bis 317 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 311 (`NOR40232930`), § 312 (`NOR40232931`), § 313 (`NOR40232932`), § 314 (`NOR40232933`), § 315 (`NOR40232934`), § 316 (`NOR40232935`), § 317 (`NOR40232936`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Älteres Recht ist nicht modelliert.

Zitate:
* **§ 314 Abs 3 Satz 1:** „Der Betriebsrat kann in der Geschäftsordnung einem Ausschuss in bestimmten Angelegenheiten die Vorbereitung und Durchführung seiner Beschlüsse übertragen.“
* **§ 313 Abs 2 Satz 4:** „Besteht ein Betriebsrat nur aus zwei Mitgliedern, kommt ein Beschluss nur bei Übereinstimmung beider Mitglieder zustande.“

## Rechtsprechung

Bei gleichem Wortlaut übernimmt das Modell die Rechnung aus `ArbVG.Geschaeftsfuehrung66` samt ihren Lesarten (etwa die Höchstfristen der Konstituierung, RS0051035, die zum ArbVG erging). Rechtssätze zu „LAG §N“ (RIS Justiz, abgerufen am 2027-01-01): keine Treffer für §§ 311 bis 317; VwGH und VfGH nicht abgefragt.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** § 314 erlaubt Ausschüssen nur „die Vorbereitung und Durchführung“ der Beschlüsse; ein selbständig beschließender Ausschuss kommt nicht vor. **Modell:** Zu geschäftsführenden Ausschüssen `offen`.

## Vergleich mit dem ArbVG

Gleich (Wortlaut, übernommen): Konstituierung und Funktionäre (§ 66 ArbVG), Sitzungen (§ 67), Beschlüsse (§ 68), Ausschüsse im Einzelfall und nach Geschäftsordnung (§ 69 Abs 1 bis 3), Geschäftsordnung (§ 70), Vertretung nach außen (§ 71), Sacherfordernisse (§ 72).
Abweichend: Anzeige der Wahl ohne Arbeitsinspektorat (§ 311 Abs 8); zur Sitzung ist nur die Behindertenvertrauensperson mitzuladen, ein Jugendvertrauensrat besteht nicht (§ 312 Abs 1); keine geschäftsführenden Ausschüsse (§ 69 Abs 4 ArbVG) und keine Regeln über sie in Geschäftsordnung und Vertretung; Fristen nach dem Europäischen Fristenübereinkommen.

## Nicht modelliert

* `@nicht-modelliert 20011524/p311/abs3/satz3: Funktionsperiode gleich der Tätigkeitsdauer, gerechnet in `Betriebsratsmandat.lag_taetigkeitLaeuft``
* `@nicht-modelliert 20011524/p311/abs6/satz4: Verweis auf § 313 Abs 2, gerechnet in `lag_brBeschluss``
* `@nicht-modelliert 20011524/p314/abs2/satz2: Sollvorschrift über die Ausschussangelegenheiten`
* `@nicht-modelliert 20011524/p314/abs4: Verweis auf § 312 Abs 4 und unbedingtes Beobachtungsrecht`
* `@nicht-modelliert 20011524/p312/abs3/satz2: Verweis auf das ASGG`
* `@nicht-modelliert 20011524/p312/abs3/satz3: Rechtsmittelausschluss, ohne Bedingung`
* `@nicht-modelliert 20011524/p313/abs4/satz3: Dokumentationspflicht ohne Rechtsfolge`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 311 bis 317 LAG (Konstituierung, Sitzungen, Beschlüsse, Vertretung) | `lag_konstituierung_fristen`, `lag_anzeige_ohne_inspektorat`

namespace AustrianLawLean.LAG.Betriebsratsfuehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG
open AustrianLawLean.ArbVG.Geschaeftsfuehrung66 (Einberufer Wahlausgang Gruppe Anlass AnzeigeStelle Gegenstand Vertreter Uebertragung)

/-- § 311 Abs 1 Satz 1 und 2: Einberufung binnen zwei Wochen und Sitzung binnen sechs Wochen nach der Wahl?
    @key 20011524/p311/abs1/satz1
    @key 20011524/p311/abs1/satz2 -/
def lag_konstituierungRechtzeitig (wahl einberufen sitzung : Datum) : Wertung :=
  (Betriebsuebergang.abBis wahl (wahl.plusTage 14) einberufen).und (Betriebsuebergang.abBis wahl (wahl.plusTage 42) sitzung)

/-- § 311 Abs 1 Satz 3: Wer darf einberufen?
    @key 20011524/p311/abs1/satz3 -/
def lag_darfEinberufenKonstituierend (e : Einberufer) (aeltestesSaeumig : Bool) : Bool := Geschaeftsfuehrung66.arbvgDarfEinberufen e aeltestesSaeumig

/-- § 311 Abs 1 Satz 4: Welche von mehreren Einberufungen gilt? Die mit den meisten Listenstimmen.
    @key 20011524/p311/abs1/satz4 -/
def lag_einberufungDurch (stimmen : List Nat) : Option Nat := Geschaeftsfuehrung66.arbvgEinberufungDurch stimmen

/-- § 311 Abs 2: Führt die Einberuferin noch den Vorsitz?
    @key 20011524/p311/abs2 -/
def lag_einberuferFuehrtVorsitz (vorsitzendeGewaehlt : Bool) : Bool := Geschaeftsfuehrung66.arbvgEinberuferFuehrtVorsitz vorsitzendeGewaehlt

/-- § 311 Abs 3: Welche Funktionen sind zu wählen?
    @key 20011524/p311/abs3/satz1
    @key 20011524/p311/abs3/satz2 -/
def lag_funktionen (fonds weitereErforderlich : Bool) : List String := Geschaeftsfuehrung66.arbvgFunktionen fonds weitereErforderlich

/-- § 311 Abs 3: Aus der Mitte mit Mehrheit der abgegebenen Stimmen gewählt? -/
def lag_funktionaerGewaehlt (ausDerMitte : Bool) (ja abgegeben : Nat) : Bool := Geschaeftsfuehrung66.arbvgFunktionaerGewaehlt ausDerMitte ja abgegeben

/-- § 311 Abs 4: Ist vor Ablauf neu zu wählen?
    @key 20011524/p311/abs4/satz1
    @key 20011524/p311/abs4/z1-3 -/
def lag_neuwahlFunktionaer (a : Anlass) : Bool := Geschaeftsfuehrung66.arbvgNeuwahlFunktionaer a

/-- § 311 Abs 5: Dürfen die beiden nicht derselben Gruppe angehören?
    @key 20011524/p311/abs5 -/
def lag_vorsitzPaarZulaessig (beideGruppenVertreten : Bool) (vorsitz stellvertretung : Gruppe) : Bool :=
  Geschaeftsfuehrung66.arbvgVorsitzPaarZulaessig beideGruppenVertreten vorsitz stellvertretung

/-- § 311 Abs 6 Satz 1 und 2: Stimmengleichheit um den Vorsitz.
    @key 20011524/p311/abs6/satz1
    @key 20011524/p311/abs6/satz2 -/
def lag_vorsitzBeiGleichheit (i j stimmenI stimmenJ : Nat) : Wahlausgang := Geschaeftsfuehrung66.arbvgVorsitzBeiGleichheit i j stimmenI stimmenJ

/-- § 311 Abs 6 Satz 3: Kommt die Stellvertretung aus der richtigen Liste? `none`: kein Losentscheid.
    @key 20011524/p311/abs6/satz3 -/
def lag_stellvertreterNachLos (losListen : Option (Nat × Nat)) (stellvertreterListe : Nat) : Option Bool :=
  Geschaeftsfuehrung66.arbvgStellvertreterNachLos losListen stellvertreterListe

/-- § 311 Abs 7: Wer führt bei zwei Mitgliedern den Vorsitz?
    @key 20011524/p311/abs7/satz1
    @key 20011524/p311/abs7/satz2
    @key 20011524/p311/abs7/satz3 -/
def lag_zweiVorsitz (einigung : Option Nat) (einVorschlag : Bool) (stimmenErste stimmenZweite : Nat) : Option Wahlausgang :=
  Geschaeftsfuehrung66.arbvgZweiVorsitz einigung einVorschlag stimmenErste stimmenZweite

/-- § 311 Abs 8: Ist die Anzeige vollständig? Inhaber, Berufsvereinigung, Interessenvertretung und Anschlag.
    @key 20011524/p311/abs8 -/
def lag_anzeigeVollstaendig (s : List AnzeigeStelle) : Bool :=
  [AnzeigeStelle.betriebsinhaber, .berufsvereinigung, .interessenvertretung, .anschlag].all s.contains

/-- § 312 Abs 1: Mindestens eine Sitzung im Monat?
    @key 20011524/p312/abs1/satz1 -/
def lag_monatErfuellt (sitzungenImMonat : Nat) : Bool := Geschaeftsfuehrung66.arbvgMonatErfuellt sitzungenImMonat

/-- § 312 Abs 1: Ordnungsgemäß geladen? Rechtzeitig, mit Tagesordnung, und die Behindertenvertrauensperson, wenn gewählt.
    @key 20011524/p312/abs1/satz2
    @key 20011524/p312/abs1/satz3 -/
def lag_ladungOrdnungsgemaess (rechtzeitig : Wertung) (mitTagesordnung vertrauenspersonGewaehlt vertrauenspersonGeladen : Bool) : Wertung :=
  Geschaeftsfuehrung66.arbvgLadungOrdnungsgemaess rechtzeitig mitTagesordnung vertrauenspersonGewaehlt vertrauenspersonGeladen

/-- § 312 Abs 2: Trägt das Verlangen? Ein Drittel, mindestens zwei Mitglieder.
    @key 20011524/p312/abs2 -/
def lag_sitzungVerlangt (verlangende mitglieder : Nat) : Bool := Geschaeftsfuehrung66.arbvgSitzungVerlangt verlangende mitglieder

/-- § 312 Abs 2: Ist die Einberufung am Tag `einberufen` noch in den zwei Wochen? -/
def lag_sitzungRechtzeitig (verlangt einberufen : Datum) : Wertung := Betriebsuebergang.abBis verlangt (verlangt.plusTage 14) einberufen

/-- § 312 Abs 3: Ordnet das Gericht die Sitzung an?
    @key 20011524/p312/abs3/satz1 -/
def lag_gerichtOrdnetSitzungAn (pflichtVerletzt antragDerBerechtigten : Bool) : Bool :=
  Geschaeftsfuehrung66.arbvgGerichtOrdnetSitzungAn pflichtVerletzt antragDerBerechtigten

/-- § 312 Abs 4: Darf die Person an der Sitzung teilnehmen? Nicht öffentlich: Mitglieder, beratend Zugezogene und die eingeladene Vertrauensperson.
    @key 20011524/p312/abs4/satz1
    @key 20011524/p312/abs4/satz2 -/
def lag_darfTeilnehmen (mitglied beratendZugezogen eingeladeneVertrauensperson : Bool) : Bool :=
  mitglied || beratendZugezogen || eingeladeneVertrauensperson

/-- § 313 Abs 1: Beschlussfähig ab der Hälfte.
    @key 20011524/p313/abs1 -/
def lag_brBeschlussfaehig (anwesend mitglieder : Nat) : Bool := Geschaeftsfuehrung66.arbvgBeschlussfaehig anwesend mitglieder

/-- § 313 Abs 2 und 3: Kommt der Beschluss zustande? `goErfuellt`: strengeres Erfordernis der Geschäftsordnung.
    @key 20011524/p313/abs2/satz1
    @key 20011524/p313/abs2/satz2
    @key 20011524/p313/abs2/satz3
    @key 20011524/p313/abs2/satz4
    @key 20011524/p313/abs3 -/
def lag_brBeschluss (g : Gegenstand) (mitglieder anwesend ja nein enthaltungen : Nat) (vorsitzJa goErfuellt : Option Bool) : Option Wertung :=
  Geschaeftsfuehrung66.arbvgBeschluss g mitglieder anwesend ja nein enthaltungen vorsitzJa goErfuellt

/-- § 313 Abs 4 Satz 1 und 2: Schriftliche oder fernmündliche Beschlussfassung nur ohne Widerspruch; vor dem 1. Juli 2021 `none`.
    @key 20011524/p313/abs4/satz1
    @key 20011524/p313/abs4/satz2 -/
def lag_umlaufZulaessig (widersprueche : Nat) (tag : Datum) : Option Bool :=
  if Datum.lt tag ⟨2021, 7, 1⟩ then none else Geschaeftsfuehrung66.arbvgUmlaufZulaessig widersprueche tag

/-- § 314 Abs 1 bis 3: Darf übertragen werden? Zu einem geschäftsführenden Ausschuss sagt das Gesetz nichts (`offen`).
    @key 20011524/p314/abs1
    @key 20011524/p314/abs2/satz1
    @key 20011524/p314/abs3/satz1
    @key 20011524/p314/abs3/satz2 -/
def lag_uebertragbar (u : Uebertragung) (inGeschaeftsordnung : Bool) : Wertung :=
  match u with
  | .mitglieder | .ausschussEinzelfall => .ja
  | .ausschussGO => .ofBool inGeschaeftsordnung
  | .geschaeftsfuehrend => .offen

/-- § 315: Geschäftsordnung mit zwei Dritteln aller Mitglieder beschlossen?
    @key 20011524/p315/t1/satz1
    @key 20011524/p315/t1/satz2
    @key 20011524/p315/z1-2 -/
def lag_geschaeftsordnungBeschlossen (ja mitglieder : Nat) : Bool := Geschaeftsfuehrung66.arbvgMehrheit .geschaeftsordnung ja 0 mitglieder none

/-- § 316 Satz 1 und 2: Vertritt die Person den Betriebsrat? Zum Vorsitz eines Ausschusses sagt das Gesetz nichts.
    @key 20011524/p316/t1/satz1
    @key 20011524/p316/t1/satz2 -/
def lag_vertritt (v : Vertreter) : Wertung :=
  match v with
  | .ausschussVorsitz _ _ => .offen
  | _ => .ofBool (Geschaeftsfuehrung66.arbvgVertritt v)

/-- § 316 Satz 3 und 4: Wirkt die Regelung am Tag `tag`? Erst mit der Verständigung.
    @key 20011524/p316/t1/satz3
    @key 20011524/p316/t1/satz4 -/
def lag_regelungWirksam (verstaendigt : Option Datum) (tag : Datum) : Wertung := Geschaeftsfuehrung66.arbvgRegelungWirksam verstaendigt tag

/-- § 317: Darf der Inhaber für die beigestellten Sachen Entgelt verlangen?
    @key 20011524/p317/t1/satz1
    @key 20011524/p317/t1/satz2 -/
def lag_entgeltFuerSachmittel (angemessen : Wertung) : Wertung := Geschaeftsfuehrung66.arbvgEntgeltFuerSachmittel angemessen

/-! ## Sätze -/

/-- Einberufung binnen zwei, Sitzung binnen sechs Wochen nach der Wahl; Sitzung auf Verlangen binnen zwei Wochen. -/
theorem lag_konstituierung_fristen :
    lag_konstituierungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ ⟨2027, 7, 13⟩ = .ja ∧
    lag_konstituierungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 16⟩ ⟨2027, 7, 13⟩ = .nein ∧
    lag_konstituierungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ ⟨2027, 7, 14⟩ = .nein ∧
    lag_konstituierungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 7, 13⟩ = .offen ∧
    lag_sitzungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ = .ja ∧ lag_sitzungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 16⟩ = .nein ∧
    lag_sitzungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ = .offen ∧ lag_sitzungVerlangt 2 6 = true ∧ lag_sitzungVerlangt 2 7 = false := by
  decide +kernel

/-- Abweichung: Das Arbeitsinspektorat braucht die Anzeige nicht, anders als nach dem ArbVG. -/
theorem lag_anzeige_ohne_inspektorat :
    lag_anzeigeVollstaendig [.betriebsinhaber, .berufsvereinigung, .interessenvertretung, .anschlag] = true ∧
    lag_anzeigeVollstaendig [.betriebsinhaber, .berufsvereinigung, .interessenvertretung] = false ∧
    Geschaeftsfuehrung66.arbvgAnzeigeVollstaendig [.betriebsinhaber, .berufsvereinigung, .interessenvertretung, .anschlag] = false := by decide

/-- Wer einberuft und wer führt. -/
theorem lag_funktionaere :
    lag_darfEinberufenKonstituierend .aeltestes false = true ∧ lag_darfEinberufenKonstituierend (.erstgereiht 5) false = false ∧
    lag_darfEinberufenKonstituierend (.erstgereiht 5) true = true ∧ lag_einberufungDurch [3, 7] = some 1 ∧
    lag_einberuferFuehrtVorsitz false = true ∧ lag_einberuferFuehrtVorsitz true = false ∧ (lag_funktionen true false).length = 3 ∧
    lag_funktionaerGewaehlt true 3 5 = true ∧ lag_funktionaerGewaehlt false 3 5 = false ∧ lag_neuwahlFunktionaer .zurueckgelegt = true ∧
    lag_neuwahlFunktionaer (.enthebung 2 4) = false ∧ lag_vorsitzPaarZulaessig true .arbeiter .arbeiter = false ∧
    lag_vorsitzPaarZulaessig false .arbeiter .arbeiter = true ∧ lag_vorsitzBeiGleichheit 0 1 5 3 = .gewaehlt 0 ∧
    lag_stellvertreterNachLos (some (0, 1)) 1 = some true ∧ lag_stellvertreterNachLos none 1 = none ∧
    lag_zweiVorsitz none true 2 5 = some (.gewaehlt 0) := by decide

/-- Sitzungen, Beschlüsse und Übertragung. -/
theorem lag_sitzungen_und_beschluesse :
    lag_monatErfuellt 0 = false ∧ lag_monatErfuellt 1 = true ∧ lag_ladungOrdnungsgemaess .ja true true false = .nein ∧
    lag_ladungOrdnungsgemaess .ja true false false = .ja ∧ lag_gerichtOrdnetSitzungAn true true = true ∧
    lag_gerichtOrdnetSitzungAn true false = false ∧ lag_darfTeilnehmen false false false = false ∧
    lag_darfTeilnehmen false true false = true ∧ lag_brBeschlussfaehig 2 4 = true ∧ lag_brBeschlussfaehig 1 4 = false ∧
    lag_brBeschluss .allgemein 2 2 1 0 0 none none = some .nein ∧ lag_brBeschluss .allgemein 3 3 2 1 0 none none = some .ja ∧
    lag_uebertragbar .ausschussGO false = .nein ∧ lag_uebertragbar .geschaeftsfuehrend true = .offen ∧
    lag_uebertragbar .mitglieder false = .ja := by decide

/-- Geschäftsordnung, Vertretung und Umlauf. -/
theorem lag_vertretung_und_umlauf :
    lag_geschaeftsordnungBeschlossen 2 3 = true ∧ lag_geschaeftsordnungBeschlossen 2 4 = false ∧ lag_vertritt .vorsitz = .ja ∧
    lag_vertritt (.stellvertretung false) = .nein ∧ lag_vertritt (.ausschussVorsitz true true) = .offen ∧
    lag_regelungWirksam none ⟨2027, 6, 1⟩ = .nein ∧ lag_regelungWirksam (some ⟨2027, 6, 1⟩) ⟨2027, 6, 2⟩ = .ja ∧
    lag_umlaufZulaessig 0 ⟨2027, 1, 1⟩ = some true ∧ lag_umlaufZulaessig 1 ⟨2027, 1, 1⟩ = some false ∧
    lag_umlaufZulaessig 0 ⟨2021, 7, 1⟩ = some true ∧ lag_umlaufZulaessig 0 ⟨2021, 6, 30⟩ = none ∧
    lag_entgeltFuerSachmittel .ja = .nein ∧ lag_entgeltFuerSachmittel .offen = .offen := by decide +kernel

/-- Kassaverwaltung nur mit Fonds; Anzeige an den Inhaber; strengeres Erfordernis der Geschäftsordnung. -/
theorem lag_grenzen_fuehrung :
    lag_funktionen true false = ["Vorsitz", "Stellvertretung", "Kassaverwaltung"] ∧
    lag_anzeigeVollstaendig [.berufsvereinigung, .interessenvertretung, .anschlag] = false ∧
    lag_brBeschluss .allgemein 3 3 2 1 0 none (some false) = some .nein := by decide +kernel

end AustrianLawLean.LAG.Betriebsratsfuehrung
