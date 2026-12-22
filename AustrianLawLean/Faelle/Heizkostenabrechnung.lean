import AustrianLawLean.HeizKG.Aufteilung
import AustrianLawLean.HeizKG.Abrechnung
import AustrianLawLean.HeizKG.Verhaeltnis
import AustrianLawLean.WEG.Verwaltung

/-!
# Fall 3.6: Heizkostenabrechnung im Mietshaus

## Sachverhalt

Im Haus Lindengasse 5 gibt es vier Wohnungen mit 50, 60, 70 und 80 m². Alle werden von einer gemeinsamen
Gasheizung mit Warmwasserbereitung versorgt, jede Wohnung hat Heizkostenverteiler. Die Eigentümerin des
Hauses betreibt die Anlage im eigenen Namen und gibt die Wärme an die Mieter weiter. Abgerechnet wird nach
dem Kalenderjahr. Für 2026 betragen die Energiekosten (Gas, Strom für die Pumpe) 10 000 Euro, die sonstigen Kosten
des Betriebes (Wartung, Ablesung) 1 000 Euro. Die vier Wohnungen haben die Verbrauchsanteile 100, 200, 300
und 400 von 1 000 Einheiten. Über die Aufteilung gibt es keine Vereinbarung. Herr Berger bewohnt die
kleinste Wohnung (50 m², 100 Einheiten) und hat im Jahr 2026 monatlich 100 Euro Vorauszahlung geleistet. Die
Abrechnung liegt erstmals am 15. Juli 2027 zur Einsicht auf. Frau Cerny (zweite Wohnung) ist am 31. Mai 2026
ausgezogen, ihr Nachmieter ist am 1. Juni 2026 eingezogen; eine Zwischenablesung hat niemand verlangt.

Wie wird aufgeteilt? War die Abrechnung rechtzeitig? Was muss Herr Berger nachzahlen, und bis wann kann
der Vermieter nachfordern? Bis wann kann Herr Berger Einwendungen erheben? Was ändert sich, wenn die
Mieter einstimmig 55 vH nach dem Verbrauch vereinbaren, oder wenn das Haus nur drei Wohnungen hätte?

## Was der Fall zeigt

Der Fall führt durch die drei Module von AP 49 (`HeizKG.Aufteilung`, `HeizKG.Abrechnung`,
`HeizKG.Verhaeltnis`) und greift auf `WEG.Frist` (Fristen), `WEG.Verwaltung` und `ABGB.Miteigentum` zurück.

* **Das HeizKG gilt, ohne Vereinbarung 70 zu 30 (`gilt_und_standard`):** Vier Nutzungsobjekte, gemeinsame
  Anlage und Verteiler: Das HeizKG gilt (§ 3 Abs 1). Mangels Vereinbarung werden 70 vH der Energiekosten
  nach dem Verbrauch und 30 vH sowie die sonstigen Kosten nach der Nutzfläche aufgeteilt (§ 13 Abs 3 Z 2,
  § 12). Die kleinste Wohnung zahlt 1 469,23 Euro (`anteile_standard`).
* **Neue Periode:** Die Periode beginnt am 1. Jänner 2026; § 29 Abs 10 (letzte Grundsätze für Perioden vor dem 31.
  Dezember 2021) spielt keine Rolle. Alle Fristenden rücken, wo sie auf einen freien Tag fallen (§ 903 ABGB, Art 5
  EuFrÜb).
* **Verspätet (`abrechnung_verspaetet`):** Die Abrechnung hätte spätestens am 30. Juni 2027 aufgelegt
  sein müssen (§ 17 Abs 1). Das ändert nichts am Anspruch auf Nachzahlung, der Abgeber kann aber auf Antrag
  des Abnehmers gerichtlich zur Abrechnung verhalten werden (§ 20, nicht modelliert); in Gemeinden mit
  Schlichtungsstelle ist zuerst diese anzurufen (§ 25 Abs 2 mit § 39 MRG).
* **Nachzahlung (`fehlbetrag_berger`):** Herr Berger hat 1 200 Euro vorausgezahlt und 1 469,23 Euro zu
  tragen: Fehlbetrag 269,23 Euro, binnen zwei Monaten ab der Abrechnung, also bis 15. September 2027 (§ 21
  Abs 5). Nachfordern kann der Vermieter nur bis zum 31. Dezember 2027 (Ausschlussfrist des § 21 Abs 6).
* **Variante mit Überschuss (`ueberschuss_variante`):** Hätte er 1 700 Euro vorausgezahlt, wäre der
  Überschuss 230,77 Euro (mehr als 10 vH der Vorauszahlungen, nach der Annahme des Modells). Er wäre bis
  zum 30. August 2027 zurückzuzahlen (zwei Monate ab dem Tag, an dem die Abrechnung hätte gelegt werden
  müssen, § 21 Abs 3) und wegen der verspäteten Information ab Ablauf der Periode zu verzinsen (§ 21 Abs 4).
* **Einwendungen (`einwendung_frist`):** Bei Rechnungslegung am 15. Juli 2027 kann Herr Berger bis 17. Jänner
  2028 schriftlich begründet einwenden (der 15. Jänner ist ein Samstag); danach gilt die Abrechnung als genehmigt (§ 24).
* **Einstimmige Vereinbarung (`vereinbarung_55`):** Einigen sich alle Abnehmer und der Abgeber schriftlich
  auf 55 vH, gilt das erst für die nachfolgende Abrechnungsperiode (§ 13 Abs 2); mit 90 vH wäre die Vereinbarung
  unzulässig (§ 10 Abs 1), mit Mehrheit allein ebenfalls nicht wirksam.
* **Abnehmerwechsel (`wechsel_cerny`):** Ohne Zwischenermittlung wird der Verbrauch nach gleich hohen
  monatlichen Anteilen berücksichtigt (§ 23 Abs 5): Auf Frau Cerny entfallen 5 von 12 Monaten der Kosten
  ihrer Wohnung (2 323,07 Euro), also 967,94 Euro, auf den Nachmieter 7 Monate, also 1 355,12 Euro.
* **Verhältnis zu MRG und WEG (`verhaeltnis_im_fall`):** Das HeizKG verdrängt den Mietrechtsschlüssel (§ 24
  Abs 1 MRG). Hätte das Haus nur drei Wohnungen, gälte das HeizKG nicht; für Mieter nach dem MRG
  (§ 24 Abs 1 mit § 17), im Wohnungseigentum der Verbrauchsbeschluss nach § 32 Abs 3 WEG mit zwei Dritteln der Anteile.

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: HeizKG
§ 3 (`NOR40234262`), § 4 (`NOR40234263`), § 10 (`NOR40234269`), § 12 (`NOR40234271`), § 13 (`NOR40234272`),
§ 17 (`NOR40234276`), § 21 (`NOR40234280`), § 23 (`NOR40234282`), § 24 (`NOR40234283`); MRG § 24
(`NOR12040719`); WEG 2002 § 32 (`NOR40240620`).

## Nicht modelliert

* Die Messung selbst (Heizkostenverteiler, Stand der Technik), Verdunstungs- und Klimakorrekturen, die Trennung
  von Heizung und Warmwasser im Einzelnen (§ 9; der Fall rechnet vereinfachend mit den gesamten Kosten, ohne sie zu
  trennen, obwohl § 9 Abs 1 die Trennung verlangt und § 10 Abs 1 von den danach ermittelten Anteilen ausgeht), die
  Abrechnungsübersicht (§ 18) und die Verfahren vor Schlichtungsstelle und Gericht (§ 20, § 25); sie rechnet der Fall
  nicht.
* Betriebskosten der Wohnung nach MRG außerhalb der Heizung (§ 21 MRG) und die Frage, ob der Vermieter die
  Kosten überhaupt auf die Mieter überwälzen darf (Vertrag, `MRG.Mietvertrag`).
* Die Höhe des Basiszinssatzes im Jahr 2026: Das Modell rechnet mit 3,5 vH als Beispielwert, nicht mit einem
  nachgeschlagenen Wert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 3.6: Heizkostenabrechnung im Mietshaus (HeizKG §§ 3, 10, 13, 17, 21, 23, 24) | `anteile_standard`, `fehlbetrag_berger`, `ueberschuss_variante`, `einwendung_frist`, `wechsel_cerny`

namespace AustrianLawLean.Faelle.Heizkostenabrechnung

open HeizKG.Aufteilung HeizKG.Abrechnung HeizKG.Verhaeltnis
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende

/-- Der Beginn der Abrechnungsperiode: 1. Jänner 2026 (neues Recht). -/
def periodenBeginn : WEG.Frist.Tag := ⟨2026, 1, 1⟩

/-- Das Ende der Abrechnungsperiode: 31. Dezember 2026. -/
def periodenEnde : WEG.Frist.Tag := ⟨2026, 12, 31⟩

/-- Die Kosten 2026: Energie 10 000 Euro, sonstige Kosten 1 000 Euro (in Cent). -/
def kosten : Kosten := ⟨1000000, 100000⟩

/-- Die Verbrauchsanteile der vier Wohnungen (von 1 000 Einheiten). -/
def verbrauch : List Nat := [100, 200, 300, 400]

/-- Die versorgbaren Nutzflächen in Hundertstel Quadratmetern (50, 60, 70, 80 m²). -/
def flaechen : List Nat := [5000, 6000, 7000, 8000]

/-- Der Tag, an dem die Abrechnung erstmals aufliegt: 15. Juli 2027. -/
def rechnungslegung : WEG.Frist.Tag := ⟨2027, 7, 15⟩

/-- Das HeizKG gilt (vier Objekte, gemeinsame Anlage, Verteiler, keine Einzelverträge); ohne Vereinbarung
    gelten 70 vH nach Verbrauch. -/
theorem gilt_und_standard :
    geltung 4 true true false = .gilt ∧
    verbrauchsprozent .heizungWarmwasser periodenBeginn periodenEnde false false ⟨none, none, none⟩ none = some 70 := by
  decide

/-- Die Aufteilung beim Standard: Herr Berger (erste Wohnung) zahlt 146 923 Cent. Die vier Anteile
    ergeben 1 099 998 Cent von 1 100 000 (zwei Cent Rest durch das Abrunden). -/
theorem anteile_standard :
    (verbrauchsprozent .heizungWarmwasser periodenBeginn periodenEnde false false ⟨none, none, none⟩ none).map
        (fun p => aufteilung kosten p verbrauch flaechen) = some [146923, 232307, 317692, 403076] ∧
    [146923, 232307, 317692, 403076].sum + 2 = kosten.gesamt := by
  decide

/-- Die Abrechnung vom 15. Juli 2027 ist verspätet; der 30. Juni wäre noch rechtzeitig gewesen. -/
theorem abrechnung_verspaetet :
    rechtzeitig (argKalender .offen) periodenEnde rechnungslegung = .nein ∧
    rechtzeitig (argKalender .offen) periodenEnde ⟨2027, 6, 30⟩ = .ja := by
  decide

/-- Herr Berger: 146 923 Cent Kosten, 120 000 Cent Vorauszahlung, Fehlbetrag 26 923 Cent; nachzuzahlen bis 15.
    September 2027; der Vermieter kann bis 31. Dezember 2027 nachfordern, nicht mehr am 1. Jänner 2028. -/
theorem fehlbetrag_berger :
    146923 - 12 * 10000 = 26923 ∧
    nachzahlungBis (argKalender .offen) rechnungslegung = .am (Datum.toTag ⟨2027, 9, 15⟩) ∧
    nachforderungInFrist (argKalender .offen) periodenEnde ⟨2027, 12, 31⟩ none = .ja ∧
    nachforderungInFrist (argKalender .offen) periodenEnde ⟨2028, 1, 1⟩ none = .nein := by
  decide

/-- Variante: 170 000 Cent Vorauszahlung, Überschuss 23 077 Cent (mehr als 10 vH der Vorauszahlungen). Die
    Rückzahlung ist bis 30. August 2027 fällig, nicht erst zwei Monate nach der verspäteten Abrechnung; die
    Verzinsung ist fällig (Information nicht fristgerecht), bei Basiszinssatz 3,5 vH zu 9,5 vH. Bei
    fristgerechter Information gäbe es keine Zinsen. -/
theorem ueberschuss_variante :
    170000 - 146923 = 23077 ∧
    rueckzahlungBis (argKalender .offen) periodenEnde rechnungslegung = .am (Datum.toTag ⟨2027, 8, 30⟩) ∧
    verzinsung 23077 170000 false = true ∧ verzinsung 23077 170000 true = false ∧ zinssatz 350 = 950 := by
  decide

/-- Einwendungen: Sechs Monate ab dem 15. Juli 2027 enden rechnerisch am Samstag, 15. Jänner 2028; die Frist rückt auf
    Montag, 17. Jänner. Am 18. Jänner gilt die Abrechnung als genehmigt. -/
theorem einwendung_frist :
    genehmigung (argKalender .offen) true rechnungslegung (some ⟨2028, 1, 17⟩) true ⟨2028, 1, 31⟩ = .nichtGenehmigt ∧
    genehmigung (argKalender .offen) true rechnungslegung (some ⟨2028, 1, 18⟩) true ⟨2028, 1, 31⟩ = .genehmigt := by
  decide

/-- Variante: einstimmig und schriftlich vereinbarte 55 vH nach Verbrauch (für die nächste Periode). Dann zahlt
    die kleinste Wohnung 160 769 Cent. 90 vH sind unzulässig (es bleibt bei 70), und ein Beschluss mit
    Mehrheit allein ändert nichts. -/
theorem vereinbarung_55 :
    (verbrauchsprozent .heizungWarmwasser periodenBeginn periodenEnde false false ⟨none, none, none⟩ (some ⟨55, true, true, true⟩)).map
        (fun p => aufteilung kosten p verbrauch flaechen) = some [160769, 236923, 313076, 389230] ∧
    verbrauchsprozent .heizungWarmwasser periodenBeginn periodenEnde false false ⟨none, none, none⟩ (some ⟨90, true, true, true⟩) = some 70 ∧
    verbrauchsprozent .heizungWarmwasser periodenBeginn periodenEnde false false ⟨none, none, none⟩ (some ⟨55, false, true, true⟩) = some 70 := by
  decide

/-- Abnehmerwechsel ohne Zwischenermittlung: Die zweite Wohnung hatte Kosten von 232 307 Cent; auf Frau Cerny
    (5 Monate) entfallen 96 794 Cent, auf den Nachmieter (7 Monate) 135 512 Cent; zusammen nicht mehr als
    die Kosten der Wohnung. -/
theorem wechsel_cerny :
    monatsanteil 232307 5 12 = 96794 ∧ monatsanteil 232307 7 12 = 135512 ∧
    96794 + 135512 ≤ 232307 := by
  decide

/-- Verhältnis zu MRG und WEG: Mit vier Objekten gilt das HeizKG, auch für Mieter. Mit nur drei Objekten gälte
    für Mieter § 17 MRG (über § 24 Abs 1 MRG), im Wohnungseigentum § 32 WEG mit dem Verbrauchsbeschluss
    (67 von 100 Anteilen reichen, 66 nicht). -/
theorem verhaeltnis_im_fall :
    kostenregime (geltung 4 true true false) .hauptmiete none = .heizKG ∧
    kostenregime (geltung 3 true true false) .hauptmiete none = .mrgParagraph17 ∧
    kostenregime (geltung 3 true true false) .wohnungseigentum none = .wegParagraph32 ∧
    WEG.Verwaltung.verbrauchsbeschlussGueltig 100 67 = true ∧
    WEG.Verwaltung.verbrauchsbeschlussGueltig 100 66 = false := by
  decide

end AustrianLawLean.Faelle.Heizkostenabrechnung
