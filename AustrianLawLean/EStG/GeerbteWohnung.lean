import AustrianLawLean.EStG.Immobilienertragsteuer
import AustrianLawLean.Grundlagen.Datum

/-!
# Hauptwohnsitzbefreiung beim Verkauf einer geerbten Wohnung: zählt die Besitzzeit des Erblassers? (EStG 1988 § 30 Abs 1 und 2 Z 1, § 124b Z 215)

Fassung: RIS, Einkommensteuergesetz 1988 (Gesetzesnummer 10004570). § 30 bis 31. 3. 2012: `NOR40124303`
(abgefragt mit `--datum 2012-03-31`); § 30 seit 1. 4. 2012, geltende Fassung am 6. Dezember 2026:
`NOR40279891`; § 124b (Übergangsrecht): `NOR40280839`. Materialien: Regierungsvorlage 1680 der
Beilagen XXIV. GP (1. Stabilitätsgesetz 2012), Erläuterungen, im Original auf parlament.gv.at gelesen.

Zitate (alle wörtlich):
* **§ 30 Abs 2 Z 1 EStG 1988 (bis 31. 3. 2012, `NOR40124303`):** „1. Eigenheimen oder Eigentumswohnungen samt Grund und
  Boden (§ 18 Abs. 1 Z 3 lit. b), wenn sie dem Veräußerer seit der Anschaffung (im Falle des unentgeltlichen
  Erwerbes unter Lebenden seit dem unentgeltlichen Erwerb) und mindestens seit zwei Jahren durchgehend als
  Hauptwohnsitz gedient haben. Im Falle eines Erwerbes von Todes wegen sind für die Fristenberechnung die
  Besitzzeiten zusammenzurechnen. Im Falle eines unentgeltlichen Erwerbes unter Lebenden gilt dies nur dann,
  wenn der Erwerber und der Rechtsvorgänger gemeinsam seit der Anschaffung ununterbrochen die Voraussetzung
  des Hauptwohnsitzes erfüllen.“
* **§ 30 Abs 1 Satz 3 EStG 1988 (seit 1. 4. 2012, `NOR40279891`):** „Bei unentgeltlich erworbenen Grundstücken ist
  auf den Anschaffungszeitpunkt des Rechtsvorgängers abzustellen.“
* **§ 30 Abs 2 Z 1 EStG 1988 (seit 1. 4. 2012):** „(2) Von der Besteuerung ausgenommen sind die Einkünfte: 1. Aus
  der Veräußerung von Eigenheimen oder Eigentumswohnungen samt Grund und Boden (§ 18 Abs. 1 Z 3 lit. b), wenn
  sie dem Veräußerer a) ab der Anschaffung oder Herstellung (Fertigstellung) bis zur Veräußerung für
  mindestens zwei Jahre durchgehend als Hauptwohnsitz gedient haben und der Hauptwohnsitz aufgegeben wird oder
  b) innerhalb der letzten zehn Jahre vor der Veräußerung mindestens fünf Jahre durchgehend als Hauptwohnsitz
  gedient haben und der Hauptwohnsitz aufgegeben wird.“
* **§ 124b Z 215 EStG 1988:** „§§ 3 Abs. 1 Z 33, 4 Abs. 3a, 20 Abs. 2, 29 Z 2, 30, 30a, 31 und § 98 Abs. 1 Z 7,
  jeweils in der Fassung des 1. Stabilitätsgesetzes 2012, BGBl. I Nr. 22/2012, treten mit 1. April 2012 in
  Kraft und sind erstmals für Veräußerungen nach dem 31. März 2012 anzuwenden“
* **ErläutRV 1680 BlgNR XXIV. GP (zu § 30 Abs 2):** „Von der Besteuerung ausgenommen sind wie bisher Eigenheime
  und Eigentumswohnungen samt Grund und Boden (§ 18 Abs. 1 Z 3 lit. b), die zwischen Anschaffung und
  Veräußerung durchgehend für mindestens zwei Jahre den Hauptwohnsitz des Veräußerers darstellen.“ Und:
  „Unentgeltliche Übertragungen stellen keine ertragsteuerlich relevanten Übertragungsvorgänge von
  Grundstücken dar und lösen daher keine Steuerpflicht aus. Im Falle des unentgeltlichen Erwerbes ist aber im
  Falle einer späteren Veräußerung auf den Anschaffungszeitpunkt und die Anschaffungs- bzw.
  Herstellungskosten des Rechtsvorgängers abzustellen.“ Die Erläuterungen sagen nichts ausdrücklich dazu, ob
  der Satz über die Zusammenrechnung der Besitzzeiten bei Erwerb von Todes wegen bewusst entfallen ist.

Quelle der Gesetzestexte: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EStG 1988 §30 Abs2 Z1" --gericht Vwgh` (20 Treffer) und `"EStG 1988 §30"` (220
Treffer, 50 gezeigt). **Keine Rechtssätze des VwGH zur Frage, ob die Besitzzeit oder die
Hauptwohnsitzzeit des Erblassers dem Erben zugerechnet wird.** Die gefundenen Rechtssätze betreffen die Größe
des Grundstücks (Ro 2025/13/0024: „üblicherweise als Bauplatz erforderlich“, bis zu 1.000 m²; Ro 2022/15/0020)
und andere Fragen. Die Einkommensteuerrichtlinien (EStR 2000) sind unten aus Findok im Original zitiert (Erlass, bindet kein Gericht).
* **BFG RV/7105679/2015 vom 22. 8. 2017** (Mietkauf; Revision zugelassen, Ausgang beim VwGH nicht geprüft):
  Das BFG verlangt für lit b wirtschaftliches Eigentum während der fünf Jahre. Zur Rolle des Rechtsvorgängers
  sagt es obiter: „In § 30 Abs. 1 EStG wird einerseits der Grundtatbestand geregelt und andererseits
  normiert: „Bei unentgeltlich erworbenen Grundstücken ist auf den Anschaffungszeitpunkt des
  Rechtsvorgängers abzustellen.“ Diese Aussage ist aber für den Grundtatbestand bedeutungslos. Sie kann nur
  eine Bedeutung für die Befreiungstatbestände des § 30 Abs. 2 Z 1 EStG haben. Für den Befreiungstatbestand
  der lit. a, welcher ausdrücklich „ab der Anschaffung“ enthält, ist die ggstdl. Aussage in § 30 Abs. 1 EStG
  jedenfalls von Belang.“ Der Fall betraf keinen Erbfall; die Aussage trägt die Entscheidung nicht.

* **Aufgabe des Hauptwohnsitzes, VwGH Ra 2022/13/0091 vom 22. 2. 2024** (Rechtssätze, Abfrage wie oben):
  „Voraussetzung für die Anwendbarkeit der Hauptwohnsitzbefreiung nach § 30 Abs. 2 Z 1 lit. a und lit. b EStG
  1988 ist die Aufgabe des Hauptwohnsitzes.“ „Dem Veräußerer ist für die Adaptierung bzw. Errichtung des neuen
  Hauptwohnsitzes eine angemessene Frist einzuräumen“, die „auch über ein Jahr hinausgehen“ kann (mit Verweis
  auf VwGH 1. 6. 2017, Ro 2015/15/0006); „jede Hauptwohnsitzaufgabe in der Zukunft (nach der Veräußerung)“
  erfüllt die Befreiung aber nicht schon. Das Modell kennt die Aufgabe nur als Wahrheitswert `aufgegeben`; die
  angemessene Frist ist Wertung des Einzelfalls und Eingabe.
* **Websuche (6. 12. 2026) zur Zurechnung der Erblasserzeit:** Auch in Entscheidungen des BFG (Findok) zu § 30
  Abs 2 Z 1 EStG, die nach „Erblasser“ und „Rechtsvorgänger“ durchsucht wurden (Mietkauf-Fälle, lit b: Eine
  Anschaffung ist nicht erforderlich), fand sich keine Entscheidung, die über die Zurechnung entscheidet.
* **EStR 2000 (Erlass des BMF, bindet kein Gericht), Issue 100, teilweise:** Im Original gelesen (Findok,
  EStR 2000, Richtlinie des BMF vom 6. 5. 2021, GZ 2021-0.103.726; Abschnitt 22.4.3.1.4 und 22.4.3.1.7, Abruf
  9. 12. 2026). Der Erlass nimmt zur Frage Stellung und folgt **Lesart B (`Lesart.nurErbe`), sogar enger**:
  * **Rz 6639:** „Da eine Anschaffung jedenfalls einen entgeltlichen Erwerb (siehe Rz 6623 ) erfordert, ergibt
    sich aus der Bezugnahme auf die Anschaffung auch, dass der 1. Tatbestand niemals bei einem unentgeltlichen
    Erwerb zur Anwendung kommen kann.“ Und: „Wurde das Eigenheim (die Eigentumswohnung) teilweise angeschafft
    bzw. hergestellt und teilweise unentgeltlich erworben, kann der 1. Tatbestand nur anteilig in Bezug auf den
    angeschafften bzw. hergestellten Teil zur Anwendung kommen.“ Abs 1 Satz 3 wird dort nicht erwähnt.
  * **Rz 6644:** „Das Hauptwohnsitzerfordernis muss für Veräußerungen ab 1.4.2012 vom Veräußerer selbst erfüllt
    worden sein. Die Hauptwohnsitzbefreiung ist damit nicht im Erb- oder Schenkungsweg übertragbar. Der 2.
    Tatbestand kann jedoch beim Rechtsnachfolger anwendbar sein, wenn er die Fünfjahresfrist unter Einrechnung
    der Zeiträume vor einem unentgeltlichen Erwerb (siehe Rz 6642 ) erfüllt.“ Beispiel dort: „K erbt die
    Eigentumswohnung der Eltern, aus der K bereits seit über fünf Jahren ausgezogen ist, und veräußert diese.
    Die Veräußerung ist nicht befreit. Wäre K innerhalb der letzten 10 Jahre mindestens fünf Jahre selbst
    Hauptwohnsitzer in dieser Wohnung (zB weil noch minderjährig), wäre die Befreiung anwendbar.“
  * **Rz 6642 (Fassung 2021):** zählt für lit b nur die eigene Hauptwohnsitznutzung des Veräußerers vor dem
    Eigentumserwerb (mit Verweis auf VwGH 24. 1. 2018, Ra 2017/13/0005); von einer Wohn- oder Besitzzeit des
    Erblassers ist nirgends die Rede.
  Folge für das Modell: Nach dem Erlass zählt die Erblasserzeit nicht (das ist Lesart B), und die lit a kommt
  beim Erben gar nicht zur Anwendung; der Erbe kann nur nach lit b (fünf Jahre eigener Hauptwohnsitz) befreit
  sein. Das Modell lässt in Lesart B die lit a beim Erben noch zu (24 Monate seit dem Erbfall genügen); es
  befreit also auch bei 24 bis 59 Monaten eigener Wohnzeit, wo der Erlass nicht befreit. Das ist hier
  festgehalten, aber nicht übernommen: Ein Erlass bindet die Gerichte nicht, und weder VwGH noch BFG haben die
  Frage entschieden (Abfragen Vwgh und Bfg „Hauptwohnsitzbefreiung Erblasser“ am 9. 12. 2026: keine
  Treffer). Das Issue bleibt deshalb offen.

## Befunde

* **Altes Recht: ausdrücklich ja (`altrecht_besitzzeit_zaehlt`):** Bis 31. 3. 2012 galt bei Erwerb von Todes
  wegen für die Frist von zwei Jahren die Zusammenrechnung der Besitzzeiten (Erblasser plus Erbe). Wer als Erbe
  einzog, nach einem Jahr verkaufte und zuvor der Erblasser die Wohnung lange besaß, war befreit, auch ohne
  Aufgabe des Hauptwohnsitzes.
* **Neues Recht: der Satz fehlt, die Frage ist offen (`lesarten_unterscheiden_sich`):** Seit 1. 4. 2012 steht kein
  Satz über Erbfälle in Z 1. Zwei Lesarten sind möglich: (A) Abs 1 Satz 3 verlegt die „Anschaffung“ in lit a
  auf den Erblasser; seine Besitzzeit zählt zu den zwei Jahren. (B) Nur der Hauptwohnsitz des Erben zählt; die
  zwei Jahre laufen ab seinem Erwerb. Der Erbe, der nach dem Erbfall zwölf Monate einzog und dann verkaufte,
  ist nach A befreit (lit a), nach B nicht (lit b braucht fünf Jahre). Entscheidung dazu: keine gefunden; die Finanzverwaltung ist enger als B: nach Rz 6639 der EStR 2000 greift lit a beim Erben nie, auch nicht mit eigener Wohnzeit (Rz 6639 und 6644, Erlass, nicht bindend; siehe Rechtsprechung).
* **Lesart A befreit mindestens so viele wie B (`lesart_b_impliziert_a`):** Wer nach B befreit ist, ist es auch nach A.
* **Mit B stimmt das Modell mit `EStG/Immobilienertragsteuer` überein (`lesart_b_wie_immobilienertragsteuer`).**
* **Aufgabe des Hauptwohnsitzes (`neues_recht_verlangt_aufgabe`):** Nach dem Wortlaut seit 1. 4. 2012 muss der
  Hauptwohnsitz aufgegeben werden; das altrechtliche Gesetz sagte das nicht (`altrecht_ohne_aufgabe`).
* **Stichtag der Veräußerung (§ 124b Z 215):** Maßgebend ist der Tag der Veräußerung, nicht der Erbfall oder der
  Kaufvertrag über die geerbte Wohnung an sich; das Modell nimmt den Tag der Veräußerung als Eingabe.

**Annahmen:** Zeiten in Monaten. Die Besitzzeit des Erblassers wird als Zahl eingegeben (von der Anschaffung bis zum
Erbfall). Der Hauptwohnsitz des Erblassers selbst wird nicht verlangt, nur sein Eigentum (alt: „Besitzzeiten“,
nach Lesart A: „Anschaffungszeitpunkt“); das ist Auslegung, nicht Wortlaut. Der Erbe muss in allen Fällen ab dem
Erbfall durchgehend dort wohnen (lit a). Bei lit b zählt nur seine eigene Wohnzeit.

## Nicht modelliert

Eigenheim samt Größe des Grund und Bodens, wirtschaftliches Eigentum, Veräußerung durch den Erben zusammen mit
dem Erblasser als Miteigentümer, Anschaffungskosten und Immobilienertragsteuer (siehe
`EStG/Immobilienertragsteuer`), Altvermögen, Herstellerbefreiung (Z 2), Wohnrecht oder Fruchtgenuss des Erben,
Erwerb im Erbweg nach dem Veräußerungsstichtag, Aufteilung unter Ehegatten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EStG.GeerbteWohnung

open Grundlagen

/-- Die zwei Lesarten für Veräußerungen ab 1. 4. 2012. -/
inductive Lesart where
  /-- A: Die Besitzzeit des Erblassers zählt zu den zwei Jahren der lit a (Abs 1 Satz 3: Anschaffung des
      Rechtsvorgängers). -/
  | erblasserZaehlt
  /-- B: Nur der Hauptwohnsitz des Erben ab seinem Erwerb zählt. -/
  | nurErbe
  deriving DecidableEq, Repr

/-- Eine geerbte Wohnung, die der Erbe verkauft (Zeiten in Monaten). -/
structure Sachverhalt where
  /-- Tag der Veräußerung (§ 124b Z 215). -/
  veraeusserung : Datum
  /-- Eigenheim oder Eigentumswohnung samt Grund und Boden (§ 18 Abs 1 Z 3 lit b). -/
  eigenheimOderWohnung : Bool := true
  /-- Monate Besitzzeit des Erblassers (Anschaffung bis Erbfall). -/
  erblasserBesitzMonate : Nat
  /-- Der Erbe hatte dort ab dem Erbfall bis zur Veräußerung durchgehend seinen Hauptwohnsitz. -/
  erbeDurchgehendSeitErbfall : Bool
  /-- Monate Hauptwohnsitz des Erben ab dem Erbfall. -/
  erbeMonateSeitErbfall : Nat
  /-- Längster durchgehender Hauptwohnsitz des Erben in den letzten zehn Jahren vor der Veräußerung (Monate). -/
  erbeLaengsterIn10Jahren : Nat
  /-- Der Hauptwohnsitz wird aufgegeben. -/
  aufgegeben : Bool
  deriving DecidableEq, Repr

/-- Auf welche Fassung der Rechtsgrundlage die Befreiung gestützt wird. -/
inductive Grundlage where
  /-- Bis 31. 3. 2012: Zusammenrechnung der Besitzzeiten. -/
  | altesRecht
  /-- Seit 1. 4. 2012, lit a. -/
  | litA
  /-- Seit 1. 4. 2012, lit b. -/
  | litB
  deriving DecidableEq, Repr

/-- Ergebnis. -/
inductive Ergebnis where
  /-- Die Einkünfte sind von der Besteuerung ausgenommen. -/
  | befreit (grundlage : Grundlage)
  /-- Keine Befreiung nach Z 1. -/
  | nichtBefreit
  deriving DecidableEq, Repr

/-- § 124b Z 215: Bis einschließlich 31. 3. 2012 gilt die alte Fassung, danach die neue. -/
def altesRecht (veraeusserung : Datum) : Bool := Datum.le veraeusserung ⟨2012, 3, 31⟩

/-- Die Eingabe für `Immobilienertragsteuer.hauptwohnsitzBefreit` nach Lesart `l`: A rechnet die Besitzzeit des
    Erblassers zu den Monaten der lit a dazu, B nicht. -/
def zuHauptwohnsitz (l : Lesart) (s : Sachverhalt) : Immobilienertragsteuer.Hauptwohnsitz where
  eigenheimOderWohnung := s.eigenheimOderWohnung
  durchgehendSeitAnschaffung := s.erbeDurchgehendSeitErbfall
  monateSeitAnschaffung :=
    match l with
    | .erblasserZaehlt => s.erblasserBesitzMonate + s.erbeMonateSeitErbfall
    | .nurErbe => s.erbeMonateSeitErbfall
  laengsterDurchgehenderInLetzten10Jahren := s.erbeLaengsterIn10Jahren
  aufgegeben := s.aufgegeben

/-- § 30 Abs 2 Z 1 in beiden Fassungen: bis 31. 3. 2012 Eigenheim, Hauptwohnsitz des Erben ab Erwerb durchgehend,
    Besitzzeiten zusammengerechnet mindestens 24 Monate, keine Aufgabe nötig (Satz 2 der alten Fassung); danach
    nach der Lesart `l` mit Aufgabe, lit a oder lit b. -/
def beurteile (l : Lesart) (s : Sachverhalt) : Ergebnis :=
  if altesRecht s.veraeusserung then
    if s.eigenheimOderWohnung && s.erbeDurchgehendSeitErbfall &&
        decide (24 ≤ s.erblasserBesitzMonate + s.erbeMonateSeitErbfall) then .befreit .altesRecht
    else .nichtBefreit
  else
    let h := zuHauptwohnsitz l s
    if h.eigenheimOderWohnung && h.aufgegeben && h.durchgehendSeitAnschaffung &&
        decide (24 ≤ h.monateSeitAnschaffung) then .befreit .litA
    else if h.eigenheimOderWohnung && h.aufgegeben &&
        decide (60 ≤ h.laengsterDurchgehenderInLetzten10Jahren) then .befreit .litB
    else .nichtBefreit

/-! ## Sätze -/

/-- Befund (§ 30 Abs 2 Z 1 alt, Satz 2): Altes Recht, Veräußerung am 31. 3. 2012: Der Erbe, der ab dem Erbfall
    durchgehend dort wohnt und nach zwölf Monaten verkauft, ist befreit, wenn die Besitzzeiten (hier 240 Monate
    des Erblassers) zusammen mindestens 24 Monate ergeben; die Lesart ist gleichgültig. -/
theorem altrecht_besitzzeit_zaehlt (l : Lesart) :
    beurteile l { veraeusserung := ⟨2012, 3, 31⟩, erblasserBesitzMonate := 240,
                  erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 12,
                  erbeLaengsterIn10Jahren := 12, aufgegeben := true } = .befreit .altesRecht := by
  cases l <;> decide

/-- Befund (alte Fassung ohne Aufgabe): Die alte Fassung verlangte nicht, dass der Hauptwohnsitz aufgegeben
    wird; die neue verlangt es. -/
theorem altrecht_ohne_aufgabe (l : Lesart) :
    beurteile l { veraeusserung := ⟨2011, 6, 1⟩, erblasserBesitzMonate := 240,
                  erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 12,
                  erbeLaengsterIn10Jahren := 12, aufgegeben := false } = .befreit .altesRecht := by
  cases l <;> decide

/-- Befund (§ 30 Abs 2 Z 1 neu): Ab 1. 4. 2012 gibt es ohne Aufgabe des Hauptwohnsitzes keine Befreiung nach
    Z 1, in jeder Lesart. -/
theorem neues_recht_verlangt_aufgabe (l : Lesart) (s : Sachverhalt)
    (h : altesRecht s.veraeusserung = false) (h2 : s.aufgegeben = false) :
    beurteile l s = .nichtBefreit := by
  simp [beurteile, h, h2, zuHauptwohnsitz]

/-- Befund (offene Frage): Der Erbe zieht nach dem Erbfall ein, wohnt zwölf Monate dort, zieht aus und
    verkauft am 1. 6. 2023. Der Erblasser besaß die Wohnung 20 Jahre. Lesart A: befreit nach lit a; Lesart B:
    nicht befreit. -/
theorem lesarten_unterscheiden_sich :
    let s : Sachverhalt := { veraeusserung := ⟨2023, 6, 1⟩, erblasserBesitzMonate := 240,
                             erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 12,
                             erbeLaengsterIn10Jahren := 12, aufgegeben := true }
    beurteile .erblasserZaehlt s = .befreit .litA ∧ beurteile .nurErbe s = .nichtBefreit := by
  decide

/-- Befund: Wer nach Lesart B befreit ist, ist es auch nach Lesart A (A rechnet nur mehr Monate an). -/
theorem lesart_b_impliziert_a (s : Sachverhalt) (h : beurteile .nurErbe s ≠ .nichtBefreit) :
    beurteile .erblasserZaehlt s ≠ .nichtBefreit := by
  obtain ⟨v, e, b, d, m, l, a⟩ := s
  by_cases hv : altesRecht v = true
  · simpa [beurteile, zuHauptwohnsitz, hv] using h
  · have hv' : altesRecht v = false := by simpa using hv
    simp only [beurteile, zuHauptwohnsitz, hv'] at *
    cases e <;> cases a <;> cases d <;> simp at * <;>
      by_cases h1 : 24 ≤ m <;> by_cases h2 : 60 ≤ l <;> by_cases h3 : 24 ≤ b + m <;> (try simp_all) <;> (try (split <;> simp_all <;> omega)) <;> (try omega)

/-- Anschluss (`EStG/Immobilienertragsteuer`): Nach Lesart B und neuem Recht ist der Erbe genau dann befreit,
    wenn das vorhandene Modell `hauptwohnsitzBefreit` für seine Daten wahr ist. -/
theorem lesart_b_wie_immobilienertragsteuer (s : Sachverhalt) (h : altesRecht s.veraeusserung = false) :
    (beurteile .nurErbe s ≠ .nichtBefreit) ↔
      Immobilienertragsteuer.hauptwohnsitzBefreit (zuHauptwohnsitz .nurErbe s) = true := by
  obtain ⟨v, e, b, d, m, l, a⟩ := s
  simp only [altesRecht] at h
  simp only [beurteile, zuHauptwohnsitz, Immobilienertragsteuer.hauptwohnsitzBefreit, altesRecht, h]
  cases e <;> cases a <;> cases d <;> simp <;> by_cases h1 : 24 ≤ m <;> by_cases h2 : 60 ≤ l <;> (try simp_all) <;> (try (split <;> simp_all <;> omega)) <;> (try omega)

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Nicht-Leerheit: Die Mutter besaß die Wohnung 20 Jahre. Der Sohn zieht nach dem Erbfall ein. Er verkauft
    nach 72 Monaten (sechs Jahre) bei Aufgabe: befreit nach lit b in beiden Lesarten. Ohne Aufgabe: nicht. Er
    zog nie ein: nicht befreit, auch altes Recht (Veräußerung 2011). Eine Wohnung, die nie Eigenheim war (kein
    Wohnungseigentum und keine Eigentumswohnung): nicht befreit. -/
theorem erbe_beispiele :
    let s : Sachverhalt := { veraeusserung := ⟨2023, 6, 1⟩, erblasserBesitzMonate := 240,
                             erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 72,
                             erbeLaengsterIn10Jahren := 72, aufgegeben := true }
    beurteile .nurErbe s = .befreit .litA ∧ beurteile .erblasserZaehlt s = .befreit .litA ∧
    beurteile .nurErbe { s with aufgegeben := false } = .nichtBefreit ∧
    beurteile .erblasserZaehlt { s with erbeDurchgehendSeitErbfall := false, erbeMonateSeitErbfall := 0,
                                        erbeLaengsterIn10Jahren := 0, veraeusserung := ⟨2011, 6, 1⟩ }
      = .nichtBefreit ∧
    beurteile .erblasserZaehlt { s with eigenheimOderWohnung := false } = .nichtBefreit := by
  decide

end AustrianLawLean.EStG.GeerbteWohnung
