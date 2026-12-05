import AustrianLawLean.GrStG.Steuer
import AustrianLawLean.GrStG.Befreiung
import AustrianLawLean.GebG.Mietvertrag
import AustrianLawLean.MRG.Mietvertrag
import AustrianLawLean.GrEStG.Steuer

/-!
# Fall 3.7: Das Mietshaus mit Bäckerei: Grundsteuer und Mietvertragsgebühr

## Sachverhalt

Frau Weiss (frei erfunden) besitzt in einer Gemeinde ein Mietwohngrundstück (sie hat es einmal um 400 000 Euro gekauft) mit sechs Wohnungen und einem
Geschäftslokal im Erdgeschoss. Der Einheitswert des Grundstücks beträgt 40 000 Euro; die Gemeinde hat einen
Hebesatz von 500 Prozent festgesetzt (Annahme des Beispiels, nicht nachgeschlagen). Die Wohnung im ersten
Stock vermietet sie neu an Herrn Mayer um 800 Euro im Monat, unbefristet. Das Geschäftslokal vermietet
sie am 20. November 2026 an eine Bäckerei um 1 500 Euro im Monat, fest auf fünf Jahre. Das Haus fällt in den
Vollanwendungsbereich des MRG. Das Nachbargrundstück gehört einem Sportverein, der dort für die
Allgemeinheit einen Sportplatz betreibt; in einer Variante betreibt der Verein gewerbsmäßig Berufssport.

Wie hoch ist die Grundsteuer, und wie hätte sie sich ohne die Ermäßigung für Mietwohngrundstücke
berechnet? Darf Frau Weiss sie auf die Mieter überwälzen? Welche Gebühr fällt für die beiden
Mietverträge an, und bis wann ist sie zu zahlen? Was ändert sich, wenn der Vertrag der Bäckerei
unbefristet wäre? Und wie sieht es für das Sportplatzgrundstück aus?

## Was der Fall zeigt

Der Fall verbindet `GrStG.Steuer`, `GrStG.Befreiung`, `GebG.Mietvertrag` und `MRG.Mietvertrag`; er
schließt an `GrEStG.Steuer` an: Beim Kauf zahlt der Erwerber Grunderwerbsteuer, danach laufend Grundsteuer, und
jeder neue Mietvertrag über ein Geschäftslokal kostet eine Vertragsgebühr, der über eine Wohnung nicht.

* **Grundsteuer (`grundsteuer_haus`):** Für ein Mietwohngrundstück gelten für die ersten 3 650 Euro des
  Einheitswertes 1 vom Tausend, für die nächsten 3 650 Euro 1,5 vom Tausend, für den Rest 2 vom Tausend
  (§ 19 Z 2 lit b GrStG): Steuermessbetrag 74,52 Euro (74,525 Euro, 0,5 Cent wird abgerundet). Bei einem Hebesatz
  von 500 Prozent beträgt der Jahresbetrag 372,60 Euro (§ 27 GrStG). Ohne Ermäßigung (allgemein 2 vom Tausend)
  wären es 80 Euro Messbetrag und 400 Euro Jahresbetrag (`ermaessigung_wirkt`).
* **Einmal und laufend (`kauf_einmal_grundsteuer_laufend`):** Die Grunderwerbsteuer fällt einmal beim Kauf an (3,5 vH
  von 400 000 Euro im Regeltarif, 14 000 Euro), die Grundsteuer jedes Jahr.
* **Überwälzung (`abwaelzung_im_haus`):** Im Vollanwendungsbereich des MRG zählen die laufenden öffentlichen
  Abgaben nach § 21 Abs 2 MRG zu den anteilig anrechenbaren; ein Verbot durch Landesrecht ist Parameter. Die
  Aufteilung unter den Mietern gehört zum MRG und ist nicht modelliert.
* **Mietvertragsgebühr (`gebuehr_wohnung`, `gebuehr_lokal`):** Der Mietvertrag mit Herrn Mayer über Wohnraum ist
  gebührenfrei (§ 33 Tarifpost 5 Abs 4 Z 1 GebG). Der Vertrag mit der Bäckerei kostet 1 vH der Miete für
  60 Monate, 900 Euro; unbefristet wären es 540 Euro (3 Jahreswerte, `unbefristet_billiger`). Frau Weiss
  rechnet die Gebühr selbst und zahlt bis 15. Jänner 2027 (zweitfolgender Monat nach der Unterzeichnung),
  oder ihre Hausverwaltung als Parteienvertreterin rechnet bis dahin und zahlt zwei Monate nach dem Monat der
  Selbstberechnung (`faelligkeit_lokal`).
* **Sportplatz (`sportplatz`):** Für den Sportverein als Eigentümer gilt die Befreiung (§ 2 Z 4: „Grundbesitz eines
  Sportvereines“), wenn er den Platz unmittelbar für sportliche Zwecke benutzt und die Voraussetzungen
  mindestens zwölf Monate bestehen (§§ 4, 5). Hätte Frau Weiss ihr eigenes Grundstück an den Verein verpachtet,
  wäre es nach dem Wortlaut kein Grundbesitz des Vereins; das Modell fragt das Eigentum nicht ab (Annahme des
  Aufrufers), Frau Weiss bliebe Schuldnerin (§ 9 Abs 1 Z 1). Bei gewerbsmäßigem Berufssport wäre er nicht begünstigt, das Modell gibt „Tatbestand nicht
  erfüllt“ aus.
* **Das Datum der Befreiung (`befreiung_folgejahr`):** Erwirbt der Verein den Platz im Jahr 2027 und besteht der
  Befreiungsgrund ab dann, ist die Steuer für 2027 noch zu zahlen, ab 2028 nicht mehr (§ 21 Abs 3 lit b GrStG).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: GrStG
§§ 9 (`NOR12042542`), 18 (`NOR40019018`), 19 (`NOR40019021`), 27 (`NOR12042560`), 2 (`NOR40100995`),
4 (`NOR40118951`), 5 (`NOR12042538`), 21 (`NOR12048895`); GebG § 33 Tarifpost 5 (`NOR40273691`); MRG § 21
(`NOR40008322`).

## Nicht modelliert

* Der Einheitswert und die Zuordnung zur Art des Grundstücks (Mietwohngrundstück oder gemischt genutzt, § 19
  Z 2 lit b) sind Eingaben; der Hebesatz ist ein Beispielwert, nicht der der Gemeinde.
* Die Aufteilung der Grundsteuer auf Mieter nach dem Nutzflächenschlüssel (§ 17 MRG), Abrechnung und
  Fristen der Betriebskosten (§ 21 Abs 3 MRG), Landesrecht über das Überwälzungsverbot.
* Gemischte Verträge, Verträge mit Wertsicherung, die Gebühr für eine Bürgschaft zum Mietvertrag
  (Tarifpost 7 Abs 2 Z 3 nimmt Bürgschaften zu befreiten Mietverträgen aus), Gebührenerhöhung bei
  verspäteter Selbstberechnung, Umsatzsteuer.
* Die Grunderwerbsteuer des damaligen Kaufs über den Regeltarif hinaus (nur als Vergleich genannt); die Reform der Einheitswerte: im Gesetzestext der Grundsteuer nicht enthalten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Mietshaus

open AustrianLawLean

/-- Einheitswert 40 000 Euro in Cent. -/
def einheitswert : Nat := 4000000

/-- Hebesatz der Gemeinde in Prozent (Annahme des Beispiels). -/
def hebesatz : Nat := 500

/-- Messbetrag 7 452 Cent (74,525 Euro, 0,5 Cent abgerundet) und Jahresbetrag 37 260 Cent. -/
theorem grundsteuer_haus :
    GrStG.Steuer.messbetrag .mietwohn einheitswert = some 7452 ∧
    GrStG.Steuer.grundsteuer .mietwohn einheitswert hebesatz = some 37260 := by
  decide

/-- Ohne Ermäßigung (2 vom Tausend): Messbetrag 80 Euro, Jahresbetrag 400 Euro; die Ermäßigung spart
    27,40 Euro im Jahr. -/
theorem ermaessigung_wirkt :
    GrStG.Steuer.messbetrag .allgemein einheitswert = some 8000 ∧
    GrStG.Steuer.grundsteuer .allgemein einheitswert hebesatz = some 40000 ∧
    40000 - 37260 = 2740 := by
  decide

/-- Vergleich mit der Grunderwerbsteuer: Der damalige Kauf um 400 000 Euro kostete einmalig 14 000 Euro
    (3,5 vH, `GrEStG.Steuer.regelSteuer`), die Grundsteuer kostet 372,60 Euro jedes Jahr. -/
theorem kauf_einmal_grundsteuer_laufend :
    GrEStG.Steuer.regelSteuer 40000000 = 1400000 ∧ 1400000 > 37260 := by
  decide

/-- Im Vollanwendungsbereich ist die Grundsteuer anteilig überwälzbar (§ 21 Abs 2 MRG). -/
theorem abwaelzung_im_haus :
    GrStG.Steuer.abwaelzung .voll false = .nachMrg21 ∧
    GrStG.Steuer.abwaelzung .voll true = .landesrechtlichVerboten := by
  decide

/-- Der Wohnungsmietvertrag (800 Euro, unbefristet) ist gebührenfrei. -/
theorem gebuehr_wohnung :
    GebG.Mietvertrag.gebuehr .wohnraum .unbestimmt 80000 0 = .befreit .wohnraum := by
  decide

/-- Der Vertrag mit der Bäckerei (1 500 Euro, fünf Jahre) kostet 900 Euro. -/
theorem gebuehr_lokal :
    GebG.Mietvertrag.gebuehr .sonstig (.bestimmt 60) 150000 0 = .gebuehr 90000 := by
  decide

/-- Unbefristet kostet der Vertrag 540 Euro, weniger als die 900 Euro bei fünf Jahren. -/
theorem unbefristet_billiger :
    GebG.Mietvertrag.gebuehr .sonstig .unbestimmt 150000 0 = .gebuehr 54000 ∧
    54000 < 90000 := by
  decide

/-- Fälligkeit: Unterzeichnung am 20. November 2026 ergibt den 15. Jänner 2027; rechnet die Hausverwaltung
    im Dezember 2026, ist der 15. Februar 2027 maßgeblich. -/
theorem faelligkeit_lokal :
    GebG.Mietvertrag.faelligkeit ⟨2026, 11, 20⟩ = ⟨2027, 1, 15⟩ ∧
    GebG.Mietvertrag.faelligkeitParteienvertreter ⟨2026, 11, 20⟩ ⟨2026, 12, 10⟩ = some ⟨2027, 2, 15⟩ := by
  decide

/-- Nutzung des Sportplatzes durch den Verein; `beruf`: gewerbsmäßiger Berufssport (§ 2 Z 4 lit b). -/
def sportNutzung (beruf : Bool) : GrStG.Befreiung.Nutzung :=
  { grund := .sportverein beruf, unmittelbar := true, wohnzweck := false, wohnAusnahme := false,
    landForstGenutzt := false, landForstAusnahme := false, miteigentumSperrt := false, monate := 36 }

/-- Der Sportplatz: befreit, wenn der Verein unmittelbar für Sport nutzt und die Voraussetzungen
    mindestens zwölf Monate bestehen; bei Berufssport nicht begünstigt. -/
theorem sportplatz :
    GrStG.Befreiung.befreiung (sportNutzung false) = .voll ∧
    GrStG.Befreiung.befreiung (sportNutzung true) = .keine .tatbestandNichtErfuellt := by
  decide

/-- Befreiung ab dem Folgejahr des Eintritts. -/
theorem befreiung_folgejahr :
    GrStG.Befreiung.befreitImJahr (some 2027) none 2027 = false ∧
    GrStG.Befreiung.befreitImJahr (some 2027) none 2028 = true := by
  decide

end AustrianLawLean.Faelle.Mietshaus
