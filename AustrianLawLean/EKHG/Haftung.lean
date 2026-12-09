import AustrianLawLean.ABGB.Schadenersatz

/-!
# Gefährdungshaftung nach dem EKHG (§§ 1, 2, 5, 7, 8, 9, 15, 16 EKHG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Eisenbahn- und Kraftfahrzeug-
haftpflichtgesetz, Gesetzesnummer 10001981: § 1 (`NOR12026251`), § 2 (`NOR40055770`), § 5
(`NOR12026255`), § 7 (`NOR12026257`), § 8 (`NOR12026258`), § 9 (`NOR12026259`), § 15
(`NOR40241345`), § 16 (`NOR40241346`).

Zitate:
* **§ 1 EKHG:** „Wird durch einen Unfall beim Betrieb einer Eisenbahn oder beim Betrieb eines
  Kraftfahrzeugs ein Mensch getötet, an seinem Körper oder an seiner Gesundheit verletzt oder eine
  Sache beschädigt, so ist der hieraus entstehende Schaden gemäß den Bestimmungen dieses
  Bundesgesetzes zu ersetzen.“
* **§ 2 Abs 2 EKHG:** „Der Begriff des Kraftfahrzeugs ist im Sinne des Kraftfahrgesetzes 1967,
  BGBl. Nr. 267, auszulegen. Soweit sich aus dem vorliegenden Bundesgesetz nichts anderes ergibt, ist
  dieses auf Kraftfahrzeuge, bei denen nach ihrer Bauart und ihrer Ausrüstung dauernd gewährleistet
  ist, daß mit ihnen auf gerader, waagrechter Fahrbahn bei Windstille eine Geschwindigkeit von 10 km
  in der Stunde nicht überschritten werden kann, nicht anzuwenden.“
* **§ 5 Abs 1 EKHG:** „Für den Ersatz der im § 1 bezeichneten Schäden haftet bei der Eisenbahn der
  Betriebsunternehmer, beim Kraftfahrzeug der Halter.“
* **§ 7 EKHG:** „(1) Hat bei der Entstehung des Schadens ein Verschulden des Geschädigten
  mitgewirkt, so ist der § 1304 Allgemeines bürgerliches Gesetzbuch anzuwenden. (2) Dem Verschulden
  des Geschädigten steht im Falle der Tötung das Verschulden des Getöteten und im Falle der
  Beschädigung einer Sache das Verschulden desjenigen gleich, der die tatsächliche Gewalt über die
  Sache ausübte.“
* **§ 9 EKHG:** „(1) Die Ersatzpflicht ist ausgeschlossen, wenn der Unfall durch ein unabwendbares
  Ereignis verursacht wurde, das weder auf einem Fehler in der Beschaffenheit noch auf einem Versagen
  der Verrichtungen der Eisenbahn oder des Kraftfahrzeugs beruhte. (2) Als unabwendbar gilt ein
  Ereignis insbesondere dann, wenn es auf das Verhalten des Geschädigten, eines nicht beim Betrieb
  tätigen Dritten oder eines Tieres zurückzuführen ist, sowohl der Betriebsunternehmer oder Halter
  als auch die mit Willen des Betriebsunternehmers oder Halters beim Betrieb tätigen Personen jede
  nach den Umständen des Falles gebotene Sorgfalt beachtet haben und der Unfall nicht unmittelbar auf
  die durch das Verhalten eines nicht beim Betrieb tätigen Dritten oder eines Tieres ausgelöste
  außergewöhnliche Betriebsgefahr zurückzuführen ist.“
* **§ 15 Abs 1 und 2 EKHG:** „(1) Die in diesem Bundesgesetz festgesetzte Haftung für Tötung und
  Verletzung von Menschen ist der Höhe nach mit 1. einem Kapitalsbetrag von 2 130 000 Euro oder 2.
  einem jährlichen Rentenbetrag von 140 000 Euro für den einzelnen Verletzten begrenzt. (2) Treffen
  Schäden, die mit einem Kapitalsbetrag abzufinden sind, mit Schäden zusammen, für die eine Rente zu
  gewähren ist, so kürzt sich der im Abs. 1 für die Rente festgesetzte Höchstbetrag um den
  Hundertsatz, den der zu leistende Kapitalsbetrag vom Kapitalshöchstbetrag ausmacht.“
* **§ 15 Abs 3 EKHG** (Auszug): „Im Falle der Tötung oder der Verletzung mehrerer Menschen durch
  dasselbe Ereignis haftet der Halter eines Kraftfahrzeugs insgesamt nur bis zu den im folgenden
  genannten Höchstbeträgen. Hierbei bleiben hinsichtlich der einzelnen Verletzten die in Abs. 1
  genannten Höchstbeträge unberührt. Übersteigen die mehreren Menschen zu leistenden Ersätze die
  nachstehenden Höchstbeträge, so verringern sich die einzelnen Ersätze in dem Verhältnis, in dem
  ihr Gesamtbetrag zum Höchstbetrag steht. Die Gesamthöchstbeträge sind: 1. für den Halter eines
  jeden Kraftfahrzeugs 6 450 000 Euro; […]“
* **§ 16 Abs 1 Z 1 und Abs 2 EKHG:** „(1) Die in diesem Bundesgesetz festgesetzte Haftung für
  Schäden an Sachen ist, selbst wenn durch dasselbe Ereignis mehrere Sachen beschädigt werden, der
  Höhe nach mit folgenden Beträgen begrenzt: 1. für den Halter eines jeden Kraftfahrzeugs oder den
  Betriebsunternehmer einer Eisenbahn (§ 2) bei einem Unfall aus dem Betrieb des Kraftfahrzeugs oder
  der Eisenbahn mit 1 340 000 Euro; […] (2) Sind auf Grund desselben Ereignisses an mehrere
  Geschädigte Ersätze zu leisten, die insgesamt die im Abs. 1 genannten Höchstbeträge übersteigen, so
  verringern sich die einzelnen Ersätze in dem Verhältnis, in dem ihr Gesamtbetrag zum Höchstbetrag
  steht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. (Die Beträge stehen im
RIS mit Leerzeichen als Tausendertrennung; sie werden hier nicht hochgerechnet.)

## Rechtsprechung

Abgefragt: `ris.py judikatur "EKHG §9" --gericht Justiz` (OGH, 191 Treffer).
* **OGH RS0153202:** „Selbst ein Kraftfahrzeughalter, dem der Entlastungsbeweis nach § 9 EKHG
  misslingt, haftet nicht, wenn die ihm zur Last gelegte Nichtbeachtung der gebotenen Sorgfalt derart
  geringfügig ist, dass sie gegenüber dem schwerwiegenden Verschulden des Geschädigten zu
  vernachlässigen ist.“ (Im Modell Teil der Verschuldensteilung, Parameter.)
* **OGH RS0058461:** „Eine außergewöhnliche Betriebsgefahr im Sinne der §§ 9 Abs 2 und 11 Abs 1 EKHG
  ist immer dann anzunehmen, wenn durch die schon durch den Betrieb des Fahrzeuges gegebene
  gewöhnliche Betriebsgefahr eine besondere Gefahrenlage hervorgerufen wird.“
* **OGH RS0058444:** „Die Frage, ob der Unfall unmittelbar durch eine außergewöhnliche
  Betriebsgefahr ausgelöst wurde, kann immer nur an Hand der Umstände des einzelnen Falles gelöst
  werden.“ Daher ist sie im Modell ein Parameter.
* **OGH 7 Ob 132/18i** vom 31. 10. 2018, RS0132380 (JJR_20181031_OGH0002_0070OB00132_18I0000_001,
  ECLI:AT:OGH0002:2018:0070OB00132.18I.1031.000; Entscheidung JJT_20181031_OGH0002_0070OB00132_18I0000_000),
  **zur CMR, nicht zum EKHG** (Analogie): „Bei Schadensteilung gemäß Art 17 Abs 5 CMR wird nicht die
  Haftungshöchstsumme geteilt, sondern geprüft, ob der Haftungsanteil des Frachtführers bei Verlust oder
  Beschädigung die Haftungshöchstgrenzen des Art 23 Abs 3 bzw Art 25 Abs 2 CMR überschreitet.“ Im Text:
  „Erst anschließend wird dann geprüft, ob der so berechnete Haftungsanteil des Frachtführers […] die
  Haftungshöchstgrenzen […] überschreitet.“ Das entspricht der Reihenfolge von `ersatzKapital`; ob sie
  auf § 15 EKHG übertragbar ist, hat der OGH dort nicht gesagt.
* **OGH 8 Ob 13/77** vom 16. 2. 1977 (RS0038808, JJT_19770216_OGH0002_0080OB00013_7700000_000): Bei
  Schadensteilung 1 : 2 (§ 7 Abs 1 EKHG) fügte der OGH dem Feststellungsausspruch die Haftung „im Rahmen
  der Haftungshöchstbeträge des EKHG“ hinzu. Die Entscheidung nennt keine Rechenreihenfolge.
* **OGH RS0109832** (Auszug): „bei Ansprüchen nach dem EKHG muss der Geschädigte nachweisen, dass die
  Schädigung beim Betrieb des Fahrzeuges erfolgte.“

## Befunde

* **Unabwendbarkeit schützt nur, wenn die Technik nicht mitgewirkt hat (`fehler_verhindert_ausschluss`):**
  Ein Fehler in der Beschaffenheit oder ein Versagen der Verrichtungen des Fahrzeugs verhindert den
  Haftungsausschluss nach § 9 Abs 1 auch bei sonst unabwendbarem Ereignis.
* **Tier oder Dritter allein genügt nicht (`tier_allein_genuegt_nicht`):** Beruht der Unfall auf dem
  Verhalten eines Tieres, so gilt er nach § 9 Abs 2 nur dann als unabwendbar, wenn außerdem alle
  gebotene Sorgfalt beachtet wurde und keine unmittelbar ausgelöste außergewöhnliche Betriebsgefahr
  vorliegt.
* **Mitverschulden wie im ABGB (`mitverschulden_wie_abgb`):** § 7 verweist auf § 1304 ABGB; das Modell
  verwendet dieselbe Teilung `ersatz`/`eigenanteil` wie dort. Der Satz selbst belegt nur, dass Ersatz und
  Eigenanteil zusammen den Schaden ergeben. Die Zurechnung nach Abs 2 steht in `anrechenbaresVerschulden`
  (`zurechnung_bei_sachschaden`, nur diese Funktion); sie ist mit `ersatz` nicht verdrahtet, den Anteil
  übergibt der Aufrufer.
* **Höchstbeträge (`kapital_nie_ueber_hoechstbetrag`, `rentengrenze_sinkt_mit_kapital`,
  `verringerung_summe_hoechstens_hoechstbetrag`):** Der Kapitalersatz für den einzelnen Verletzten
  ist höchstens 2 130 000 Euro; je mehr Kapital, desto kleiner oder gleich die Rentengrenze (Treppenfunktion,
  bei vollem Kapital null); bei mehreren Geschädigten steigt die Summe der verringerten Ersätze nie über
  den Höchstbetrag.

**Annahmen:** (1) Beträge in ganzen Cent. (2) Dass der Unfall „beim Betrieb“ geschah, dass ein
Ereignis unabwendbar ist, Sorgfalt beachtet wurde und eine außergewöhnliche Betriebsgefahr
vorliegt, sind Parameter (unbestimmte Begriffe, Einzelfall, RS0058444). (3) Für die Höhe wird zuerst
das Mitverschulden berücksichtigt und dann der Höchstbetrag angewendet (`ersatzKapital`); die
Reihenfolge ist im Gesetz nicht geregelt (**Annahme, offen**; kein OGH-Beleg zu § 15 EKHG gefunden).
Issue #12, teilweise: Der OGH hat die Reihenfolge für das EKHG nicht ausdrücklich entschieden. Für die
Parallele CMR Art 17 Abs 5 und Art 23 Abs 3 hat er sie entschieden: erst Schadensteilung, dann
Höchstgrenze (OGH 7 Ob 132/18i, RS0132380, siehe unten; **Analogie**, nicht EKHG). Die Praxis der
Feststellungsurteile zum EKHG (Quote, „im Rahmen der Haftungshöchstbeträge“) ist damit vereinbar, sie
entscheidet die Frage aber nicht. Abgefragt (Issue #12, Stand 9. 12. 2026): OGD-API Justiz, Volltext
„Haftungshöchstbetrag Mitverschulden“, „Höchstbetrag Verschuldensteilung EKHG“, „Haftungshöchstgrenze
Verschuldensteilung“, „Quotenvorrecht EKHG“ und Verwandtes (rund 25 Treffer, die einschlägigen gelesen:
2 Ob 23/91, 8 Ob 13/77, 2 Ob 35/09z, 2 Ob 69/84, 2 Ob 150/00y, 2 Ob 97/07i, 8 Ob 50/87, 2 Ob 260/04f);
Luftfahrtgesetz §§ 148 bis 153 (Höchstbeträge, § 152 Abs 2 Verhältniskürzung bei mehreren Geschädigten,
keine Regel zur Reihenfolge mit Mitverschulden); Materialien zur EKHG-Novelle 2022 (Anhebung der
Beträge, nichts zum Mitverschulden), Materialien 1959 nicht gefunden. (4) Die Verringerung nach § 15 Abs 3 und
§ 16 Abs 2 rundet jeden Ersatz ab.

## Nicht modelliert

* Die Eisenbahn im Einzelnen (§ 2 Abs 1), das Schadensumfang-Kapitel (§§ 12 bis 14: Rente,
  Kapitalabfindung, Mehrbedarf), § 9a (Beförderung), § 10 (Fahrzeuge in Betrieb gesetzt), § 11
  (Ausgleich unter mehreren Beteiligten), § 6 (Schwarzfahrt), § 5 Abs 2 (mehrere Halter zur
  ungeteilten Hand), § 8 (mehrere Beteiligte: der Geschädigte kann sich an jeden halten, Haftung zur
  ungeteilten Hand bis zu den Höchstbeträgen; der Regress unter ihnen steht in § 11).
* § 3 (beförderte Personen): Das Gesetz gilt nicht für Personen, die ohne den Willen des Halters befördert
  wurden oder beim Betrieb tätig waren (`NOR40055771`). Das Modell nimmt an, dass Insassen mit Willen des
  Halters mitfahren und nicht beim Betrieb tätig sind (so in `Faelle/HundUndFahrrad.lean`, Mia).
* § 15 Abs 3 Z 2 und 3 (Omnibusse, Lastkraftwagen, Gefahrgut) und § 16 Abs 1 Z 2 (Gefahrgut); § 16
  Abs 3 (Liegenschaften bei Eisenbahnunfällen). Ob die Höchstbeträge bei Verschuldenshaftung
  nach dem ABGB gelten, ist nicht modelliert.
* Rechtsprechung zur Betriebsgefahr (Abgrenzung „beim Betrieb“) und zur Verschuldensteilung
  zwischen Halter und Geschädigtem; die Anspruchsgrundlage des Lenkers (§ 1295 ABGB) siehe
  `ABGB/Schadenersatz.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EKHG.Haftung

open ABGB.Schadenersatz

/-! ## Anwendungsbereich und Haftender (§§ 1, 2, 5) -/

/-- Eisenbahn oder Kraftfahrzeug (§ 1). -/
inductive Betriebsart where
  | eisenbahn
  | kraftfahrzeug
  deriving DecidableEq, Repr

/-- Wer haftet (§ 5 Abs 1). -/
inductive Haftender where
  | betriebsunternehmer
  | halter
  deriving DecidableEq, Repr

/-- § 5 Abs 1: bei der Eisenbahn der Betriebsunternehmer, beim Kraftfahrzeug der Halter. -/
def haftender : Betriebsart → Haftender
  | .eisenbahn => .betriebsunternehmer
  | .kraftfahrzeug => .halter

/-- Art des Schadens (§ 1): Tötung, Verletzung eines Menschen oder Sachschaden. -/
inductive Schadensart where
  | tod
  | verletzung
  | sache
  deriving DecidableEq, Repr

/-- Der Unfall, soweit der Anwendungsbereich betroffen ist. -/
structure Unfall where
  /-- Eisenbahn oder Kraftfahrzeug. -/
  art : Betriebsart
  /-- § 1: Der Unfall geschah „beim Betrieb“ (unbestimmt; vom Geschädigten zu beweisen, RS0109832). -/
  beimBetrieb : Bool
  /-- § 1: die Art des Schadens. -/
  schaden : Schadensart
  /-- § 2 Abs 2: Höchstgeschwindigkeit des Kraftfahrzeugs nach Bauart und Ausrüstung in km/h (auf
      gerader, waagrechter Fahrbahn bei Windstille). -/
  bauartHoechstgeschwindigkeit : Nat
  deriving DecidableEq, Repr

/-- § 1 mit § 2 Abs 2: Das Gesetz gilt für Unfälle beim Betrieb; Kraftfahrzeuge, die bauartbedingt nicht
    schneller als 10 km/h fahren können, sind (soweit sich nichts anderes ergibt) ausgenommen. -/
def anwendbar (u : Unfall) : Bool :=
  u.beimBetrieb &&
    (match u.art with
     | .eisenbahn => true
     | .kraftfahrzeug => decide (10 < u.bauartHoechstgeschwindigkeit))

/-! ## Haftungsausschluss (§ 9) -/

/-- Die Tatsachen zur Entlastung nach § 9; alle Parameter (unbestimmte Begriffe). -/
structure Entlastung where
  /-- § 9 Abs 1: Das Ereignis war aus anderen Gründen unabwendbar. -/
  sonstUnabwendbar : Bool
  /-- § 9 Abs 2: Das Ereignis ist auf das Verhalten des Geschädigten, eines nicht beim Betrieb tätigen
      Dritten oder eines Tieres zurückzuführen. -/
  verhaltenGeschaedigterDritterOderTier : Bool
  /-- § 9 Abs 2: Der Halter (Betriebsunternehmer) und die beim Betrieb tätigen Personen haben jede nach
      den Umständen gebotene Sorgfalt beachtet. -/
  gebotenSorgfaltBeachtet : Bool
  /-- § 9 Abs 2: Der Unfall ist unmittelbar auf die durch das Verhalten eines Dritten oder Tieres
      ausgelöste außergewöhnliche Betriebsgefahr zurückzuführen (RS0058461, RS0058444). -/
  ausserordentlicheBetriebsgefahr : Bool
  /-- § 9 Abs 1: Fehler in der Beschaffenheit oder Versagen der Verrichtungen des Fahrzeugs. -/
  fehlerOderVersagen : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Als unabwendbar gilt ein Ereignis insbesondere, wenn alle drei Voraussetzungen vorliegen
    (zurückzuführen auf Geschädigten, Dritten oder Tier; Sorgfalt; keine unmittelbar ausgelöste
    außergewöhnliche Betriebsgefahr). Daneben bleibt Unabwendbarkeit aus anderen Gründen. -/
def unabwendbar (e : Entlastung) : Bool :=
  e.sonstUnabwendbar ||
    (e.verhaltenGeschaedigterDritterOderTier && e.gebotenSorgfaltBeachtet
      && !e.ausserordentlicheBetriebsgefahr)

/-- § 9 Abs 1: Die Ersatzpflicht ist ausgeschlossen bei unabwendbarem Ereignis, das nicht auf einem
    Fehler in der Beschaffenheit oder einem Versagen der Verrichtungen beruhte. -/
def haftungAusgeschlossen (e : Entlastung) : Bool :=
  unabwendbar e && !e.fehlerOderVersagen

/-- Ergebnis der Prüfung des EKHG. „Nicht anwendbar“ ist nicht „keine Haftung“: andere
    Anspruchsgrundlagen (§ 1295 ABGB) bleiben offen. -/
inductive Ergebnis where
  /-- Das EKHG ist nicht anwendbar (§§ 1, 2). -/
  | nichtAnwendbar
  /-- Gefährdungshaftung des Halters (Betriebsunternehmers); Höhe siehe `ersatzKapital`. -/
  | haftet
  /-- Ersatzpflicht ausgeschlossen (§ 9). -/
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- Prüfung: Anwendungsbereich (§§ 1, 2), dann Haftungsausschluss (§ 9). -/
def pruefe (u : Unfall) (e : Entlastung) : Ergebnis :=
  if !anwendbar u then .nichtAnwendbar
  else if haftungAusgeschlossen e then .ausgeschlossen
  else .haftet

/-- Befund (§ 9 Abs 1): Ein Fehler in der Beschaffenheit oder ein Versagen der Verrichtungen des
    Fahrzeugs verhindert den Haftungsausschluss, auch bei sonst unabwendbarem Ereignis. -/
theorem fehler_verhindert_ausschluss (u : Unfall) (e : Entlastung) (hu : anwendbar u = true)
    (h : e.fehlerOderVersagen = true) : pruefe u e = .haftet := by
  simp [pruefe, haftungAusgeschlossen, hu, h]

/-- Befund (§ 9 Abs 2): Allein, dass ein Tier den Unfall ausgelöst hat, schließt die Haftung nicht aus:
    wurde die gebotene Sorgfalt nicht beachtet, haftet der Halter (sofern nicht aus anderem Grund
    unabwendbar). -/
theorem tier_allein_genuegt_nicht (u : Unfall) (hu : anwendbar u = true) :
    pruefe u ⟨false, true, false, false, false⟩ = .haftet := by
  simp [pruefe, haftungAusgeschlossen, unabwendbar, hu]

/-- Beispiele: ein Kraftfahrzeug im Betrieb (30 km/h Bauart oder mehr); Haftung, wenn die Sorgfalt
    fehlte; Ausschluss bei Tier und beachteter Sorgfalt; kein Ausschluss bei außergewöhnlicher
    Betriebsgefahr oder Fehler am Fahrzeug; Rasenmäher (Bauart 6 km/h): nicht anwendbar. -/
example :
    let kfz : Unfall := ⟨.kraftfahrzeug, true, .verletzung, 130⟩
    pruefe kfz ⟨false, true, false, false, false⟩ = .haftet ∧
    pruefe kfz ⟨false, true, true, false, false⟩ = .ausgeschlossen ∧
    pruefe kfz ⟨false, true, true, true, false⟩ = .haftet ∧
    pruefe kfz ⟨true, false, false, false, true⟩ = .haftet ∧
    pruefe { kfz with bauartHoechstgeschwindigkeit := 6 } ⟨true, false, false, false, false⟩
      = .nichtAnwendbar ∧
    pruefe { kfz with beimBetrieb := false } ⟨false, false, false, false, false⟩ = .nichtAnwendbar ∧
    pruefe { kfz with art := .eisenbahn, bauartHoechstgeschwindigkeit := 0 }
      ⟨true, false, false, false, false⟩ = .ausgeschlossen := by
  decide

/-! ## Mitverschulden (§ 7) -/

/-- § 7 Abs 2: Dem Verschulden des Geschädigten steht im Fall der Tötung das Verschulden des
    Getöteten und im Fall der Beschädigung einer Sache das Verschulden desjenigen gleich, der die
    tatsächliche Gewalt über die Sache ausübte. Gibt zurück, ob ein anrechenbares Verschulden vorliegt
    (es kommt auf den Grad nicht an: § 1304 teilt verhältnismäßig). -/
def anrechenbaresVerschulden (art : Schadensart) (verschuldenGeschaedigter verschuldenGetoeteter
    verschuldenSachgewalt : Bool) : Bool :=
  match art with
  | .verletzung => verschuldenGeschaedigter
  | .tod => verschuldenGetoeteter
  | .sache => verschuldenSachgewalt

/-- Befund (§ 7 Abs 1): Der Ersatz ist derselbe wie nach § 1304 ABGB. -/
theorem mitverschulden_wie_abgb (schaden : Nat) (a : Anteil) :
    ersatz schaden a + eigenanteil schaden a = schaden :=
  (mitverschulden_summe schaden a).1

/-- Befund (§ 7 Abs 2): Bei Sachschaden zählt das Verschulden des Gewaltausübers (etwa eines
    Fahrers oder Entlehners), nicht das des Eigentümers. -/
theorem zurechnung_bei_sachschaden (g t s : Bool) :
    anrechenbaresVerschulden .sache g t s = s := rfl

/-! ## Höchstbeträge (§§ 15, 16) -/

/-- § 15 Abs 1 Z 1: Kapitalsbetrag 2 130 000 Euro je Verletzten, in Cent. -/
def kapitalHoechstCent : Nat := 213000000

/-- § 15 Abs 1 Z 2: jährlicher Rentenbetrag 140 000 Euro je Verletzten, in Cent. -/
def rentenHoechstCent : Nat := 14000000

/-- § 15 Abs 3 Z 1: Gesamthöchstbetrag 6 450 000 Euro für den Halter eines jeden Kraftfahrzeugs bei
    Tötung oder Verletzung mehrerer Menschen, in Cent. -/
def gesamtHoechstPersonenCent : Nat := 645000000

/-- § 16 Abs 1 Z 1: 1 340 000 Euro für Sachschäden je Halter oder Betriebsunternehmer, in Cent. -/
def sachHoechstCent : Nat := 134000000

/-- § 15 Abs 1 Z 1: Kapitalersatz, begrenzt auf den Kapitalshöchstbetrag. -/
def kapitalBegrenzt (kapital : Nat) : Nat := min kapital kapitalHoechstCent

/-- § 15 Abs 2: Der Rentenhöchstbetrag kürzt sich um den Hundertsatz, den der zu leistende
    Kapitalsbetrag vom Kapitalshöchstbetrag ausmacht (abgerundet). -/
def rentenGrenze (kapitalBetrag : Nat) : Nat :=
  rentenHoechstCent * (kapitalHoechstCent - min kapitalBetrag kapitalHoechstCent) / kapitalHoechstCent

/-- § 15 Abs 1 Z 2 mit Abs 2: Rentenersatz (jährlich), begrenzt auf die gekürzte Rentengrenze. -/
def rentenBegrenzt (kapitalBetrag rente : Nat) : Nat := min rente (rentenGrenze kapitalBetrag)

/-- Kapitalersatz des Haftpflichtigen für einen einzelnen Verletzten nach Mitverschulden (§ 7, § 1304
    ABGB) und Höchstbetrag (§ 15 Abs 1 Z 1); Reihenfolge Mitverschulden, dann Höchstbetrag
    (Annahme). -/
def ersatzKapital (schaden : Nat) (a : Anteil) : Nat :=
  kapitalBegrenzt (ersatz schaden a)

/-- Befund (§ 15 Abs 1): Der Kapitalersatz überschreitet nie 2 130 000 Euro. -/
theorem kapital_nie_ueber_hoechstbetrag (schaden : Nat) (a : Anteil) :
    ersatzKapital schaden a ≤ kapitalHoechstCent := by
  unfold ersatzKapital kapitalBegrenzt
  exact Nat.min_le_right _ _

/-- Befund (§ 15 Abs 1): Der Kapitalersatz ist nie größer als der ersatzfähige Schaden. -/
theorem kapital_nie_ueber_schaden (schaden : Nat) (a : Anteil) :
    ersatzKapital schaden a ≤ schaden :=
  Nat.le_trans (Nat.min_le_left _ _) (mitverschulden_summe schaden a).2

/-- Befund (§ 15 Abs 2): Wird der volle Kapitalshöchstbetrag geleistet, bleibt für die Rente nichts;
    je mehr Kapital, desto kleiner die Rentengrenze. -/
theorem rentengrenze_sinkt_mit_kapital (k k' : Nat) (h : k ≤ k') :
    rentenGrenze k' ≤ rentenGrenze k ∧ rentenGrenze kapitalHoechstCent = 0 := by
  constructor
  · unfold rentenGrenze
    apply Nat.div_le_div_right
    apply Nat.mul_le_mul_left
    have h1 : min k kapitalHoechstCent ≤ min k' kapitalHoechstCent := by omega
    have h2 : min k' kapitalHoechstCent ≤ kapitalHoechstCent := Nat.min_le_right _ _
    omega
  · simp [rentenGrenze]

/-- § 15 Abs 3, § 16 Abs 2: Übersteigt der Gesamtbetrag `gesamt` aller Ersätze den Höchstbetrag
    `hoechst`, so verringert sich jeder einzelne Ersatz im Verhältnis `hoechst` zu `gesamt`
    (abgerundet). -/
def verringert (einzel gesamt hoechst : Nat) : Nat :=
  if gesamt ≤ hoechst then einzel else einzel * hoechst / gesamt

/-- Befund (§ 15 Abs 3, § 16 Abs 2): Die Verringerung macht keinen Ersatz größer; liegt der Gesamtbetrag
    unter dem Höchstbetrag, bleibt jeder Ersatz unverändert. -/
theorem verringerung_nie_hoeher (einzel gesamt hoechst : Nat) :
    verringert einzel gesamt hoechst ≤ einzel ∧
    (gesamt ≤ hoechst → verringert einzel gesamt hoechst = einzel) := by
  refine ⟨?_, fun hg => by simp [verringert, hg]⟩
  unfold verringert
  split
  · exact Nat.le_refl _
  · rename_i hg
    apply Nat.div_le_of_le_mul
    have : einzel * hoechst ≤ einzel * gesamt := Nat.mul_le_mul_left _ (by omega)
    rw [Nat.mul_comm gesamt einzel]
    exact this

private theorem summe_verringert_aux (S H : Nat) :
    ∀ es : List Nat, (es.map (fun e => e * H / S)).sum * S ≤ es.sum * H
  | [] => by simp
  | e :: es => by
    have ih := summe_verringert_aux S H es
    have h1 := Nat.div_mul_le_self (e * H) S
    simp only [List.map_cons, List.sum_cons, Nat.add_mul]
    omega

/-- Befund (§ 15 Abs 3, § 16 Abs 2): Übersteigt der Gesamtbetrag (die Summe aller Ersätze) den
    Höchstbetrag, so überschreitet die Summe der verringerten Ersätze den Höchstbetrag nie. -/
theorem verringerung_summe_hoechstens_hoechstbetrag (es : List Nat) (hoechst : Nat)
    (hg : hoechst < es.sum) :
    (es.map (fun e => verringert e es.sum hoechst)).sum ≤ hoechst := by
  have hm : es.map (fun e => verringert e es.sum hoechst) = es.map (fun e => e * hoechst / es.sum) := by
    apply List.map_congr_left
    intro e _
    simp [verringert, Nat.not_le.mpr hg]
  rw [hm]
  have h := summe_verringert_aux es.sum hoechst es
  have hpos : 0 < es.sum := Nat.lt_of_le_of_lt (Nat.zero_le _) hg
  apply Nat.le_of_mul_le_mul_right _ hpos
  rw [Nat.mul_comm hoechst es.sum]
  exact h

/-- Beispiel: Drei Verletzte mit Ersätzen von 3, 3 und 2 Millionen Euro bei einem Höchstbetrag von
    4 Millionen: jeder Ersatz sinkt im Verhältnis 4 zu 8 auf die Hälfte (in Cent). -/
example :
    verringert 300000000 800000000 400000000 = 150000000 ∧
    verringert 200000000 800000000 400000000 = 100000000 ∧
    verringert 300000000 300000000 400000000 = 300000000 := by
  decide

/-- Beispiele: Die Grenzen im Wortlaut: 2 130 000 Euro Kapital, 140 000 Euro Rente; bei halbem Kapital
    (1 065 000 Euro) bleibt die halbe Rente (70 000 Euro); Mitverschulden vor Höchstbetrag: 5 000 000
    Euro Schaden werden ohne Mitverschulden auf 2 130 000 Euro begrenzt, bei halbem Mitverschulden
    (2 500 000 Euro Ersatz) ebenfalls, bei drei Vierteln (1 250 000 Euro Ersatz) nicht. -/
example :
    kapitalHoechstCent = 2130000 * 100 ∧ rentenHoechstCent = 140000 * 100 ∧
    gesamtHoechstPersonenCent = 6450000 * 100 ∧ sachHoechstCent = 1340000 * 100 ∧
    rentenGrenze 106500000 = 7000000 ∧ rentenGrenze 0 = rentenHoechstCent ∧
    rentenBegrenzt 106500000 9000000 = 7000000 ∧ rentenBegrenzt 106500000 5000000 = 5000000 ∧
    ersatzKapital 500000000 (some (0, 1)) = 213000000 ∧
    ersatzKapital 500000000 (some (1, 2)) = 213000000 ∧
    ersatzKapital 500000000 (some (3, 4)) = 125000000 := by
  decide

/-- Issue #12: Die Reihenfolge ändert das Ergebnis. Bei 5 000 000 Euro Schaden und einem Viertel
    Eigenverschulden (Ersatz drei Viertel) gibt „erst Mitverschulden, dann Höchstbetrag“ (Modell,
    Analogie CMR, OGH 7 Ob 132/18i) 2 130 000 Euro; „erst Höchstbetrag, dann Mitverschulden“ gäbe nur
    1 597 500 Euro. Liegt der Schaden unter dem Höchstbetrag, stimmen beide überein. -/
example :
    kapitalBegrenzt (ersatz 500000000 (some (1, 4))) = 213000000 ∧
    ersatz (kapitalBegrenzt 500000000) (some (1, 4)) = 159750000 ∧
    kapitalBegrenzt (ersatz 100000000 (some (1, 4))) = ersatz (kapitalBegrenzt 100000000) (some (1, 4)) := by
  decide

end AustrianLawLean.EKHG.Haftung
