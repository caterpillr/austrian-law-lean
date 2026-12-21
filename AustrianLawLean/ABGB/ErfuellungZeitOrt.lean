import AustrianLawLean.Grundlagen.Wertung

/-!
# Erfüllungszeit und Erfüllungsort (§§ 904, 905 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 904 (`NOR12018628`), § 905 (`NOR40162131`).

Zitate:
* **§ 904 ABGB:** „Ist keine gewisse Zeit für die Erfüllung des Vertrages bestimmt worden; so kann sie sogleich, nähmlich ohne unnöthigen Aufschub, gefordert werden. Hat der Verpflichtete die Erfüllungszeit seiner Willkühr vorbehalten; so muß man entweder seinen Tod abwarten, und sich an die Erben halten; oder, wenn es um eine bloß persönliche, nicht vererbliche, Pflicht zu thun ist, die Erfüllungszeit von dem Richter nach Billigkeit festsetzen lassen. Letzteres findet auch dann Statt, wenn der Verpflichtete die Erfüllung, nach Möglichkeit, oder Thunlichkeit versprochen hat. Uebrigens müssen die Vorschriften, welche oben (§§ 704 – 706) in Rücksicht der den letzten Anordnungen beygerückten Zeitbestimmung gegeben werden, auch hier angewendet werden.“
* **§ 905 ABGB:** „(1) Kann der Erfüllungsort weder aus der Verabredung noch aus der Natur oder dem Zwecke des Geschäftes bestimmt werden, so ist an dem Orte zu leisten, wo der Schuldner zur Zeit des Vertragsabschlusses seinen Wohnsitz hatte, oder, wenn die Verbindlichkeit im Betriebe des gewerblichen oder geschäftlichen Unternehmens des Schuldners entstand, am Orte der Niederlassung. Für das Maß und das Gewicht ist der Ort der Erfüllung maßgeblich. (2) Aus der Übernahme der Kosten der Versendung durch den Schuldner allein folgt noch nicht, dass der Ort, an den die Versendung zu erfolgen hat, für den Schuldner als Erfüllungsort zu gelten hat. (3) Die Gefahr für eine mit Willen des Gläubigers an einen anderen Ort als den Erfüllungsort übersendete Sache geht mit dem Zeitpunkt der Übergabe (§ 429) an den Gläubiger über.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §904"` (81 Treffer, die ersten zehn mit Text gelesen), `"ABGB §905"` (175 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 904, OGH RS0123392** (`ECLI:AT:OGH0002:2008:RS0123392`, 5 Entscheidungen, zuletzt 2025): »Die Fälligkeit richtet sich primär nach (ausdrücklicher oder konkludenter) Vereinbarung, wobei der Vertragszweck eine maßgebende Rolle spielt, und nach Gesetz, subsidiär auch nach der Natur der Leistung. Erst bei Versagen dieser Bestimmungsgründe ist ‚ohne unnötigen Aufschub‘ zu leisten« (die inneren Anführungszeichen sind angepasst). Siehe Spannungen.
* **§ 904, OGH RS0017598** (`ECLI:AT:OGH0002:1974:RS0017598`, 5 Entscheidungen, zuletzt 2025): Die in einem Vertrag nicht bestimmte Leistungsfrist sei nicht nach § 904 Satz 3 ABGB, sondern nach § 1418 Abs 1 ABGB zu beurteilen; danach müsse die Frist zunächst aus der Natur der Sache zu bestimmen getrachtet werden. Zur Zählweise der Sätze siehe Spannungen.
* **§ 904, OGH RS0017614** (`ECLI:AT:OGH0002:1975:RS0017614`, 19 Entscheidungen, zuletzt 2023): »Ist die Zahlungsfrist oder der Zahlungstag nicht bestimmt, tritt der Verzug des Schuldners erst ein, wenn der Gläubiger gemahnt hat«. Die Mahnung sei an keine Form gebunden. Das Modell führt es als `verzug904`.
* **§ 904, OGH RS0017714** (`ECLI:AT:OGH0002:1956:RS0017714`, 20 Entscheidungen, zuletzt 2023): Zahlung nach Tunlichkeit und Möglichkeit bedeute ein sehr weitgehendes Zugeständnis des Gläubigers und dürfe nur bei klarem Nachweis angenommen werden; der Schuldner müsse die behauptete Abrede beweisen, »sonst ist auf die Mahnung hin jederzeit zu leisten«. **RS0017709** (je gelesen): Eine solche Vereinbarung müsse ausdrücklich getroffen werden oder deutlich erkennbar sein. **RS0017626**: Sie stelle es dem Schuldner nicht anheim, nach Belieben zu zahlen; bei der Festsetzung der Erfüllungszeit seien die Interessen beider Parteien zu berücksichtigen. Nicht modelliert.
* **§ 904, OGH RS0017554, RS0017597, RS0017592, RS0017622** (je gelesen): Stundung schiebe in der Regel nur die Geltendmachung hinaus, nicht die Fälligkeit (RS0017554); eine reine Stundung hemme die Verjährung (RS0017597); Fälligkeit des Entgelts hänge bei genauer Abrechnung an der ordnungsgemäßen Rechnungslegung (RS0017592); ein Darlehen ohne Rückzahlungstermin sei sofort rückforderbar, doch nicht früher, als es der Zweck der Darlehensgewährung oder die Parteiabsicht ergibt (RS0017622). Nicht modelliert.
* **§ 905, OGH RS0017635** (`ECLI:AT:OGH0002:1974:RS0017635`, 2019): »Erfüllungsort ist der Ort, an dem der Schuldner zu leisten hat, und es begründet der vereinbarte Leistungsort den Gerichtsstand des Erfüllungsortes.« **RS0018175** (je gelesen): Bei der Arbeitspflicht ergebe sich der Ort meist aus dem Standort des Betriebes bei Vertragsabschluss. **RS0017638**: Der Verbesserungsanspruch sei am Erfüllungsort der Vertragsleistung zu erfüllen. **RS0108203**: Annahmeverzug des Gläubigers setze auch bei der Holschuld Leistungsbereitschaft und Leistungsfähigkeit des Schuldners voraus. Nicht modelliert.
* **§ 905, OGH RS0107960** (`ECLI:AT:OGH0002:1997:RS0107960`, 9 Entscheidungen, zuletzt 2022) spricht von der »Gefahrtragungsregel des § 905 Abs 2 ABGB« für Geldzahlungen (der Schuldner trage bis zur Zahlung in der vereinbarten Weise die Gefahr des zufälligen Verlustes). Der geltende § 905 Abs 2 handelt von den Kosten der Versendung; die Gefahr der Geldzahlung regelt § 907a Abs 2 (`ABGB.Geldschuld`). **RS0010472** (`ECLI:AT:OGH0002:1971:RS0010472`, zuletzt 2024, im RIS auch bei § 905 Abs 2 eingeordnet) betrifft den Treuhänder, auf dessen Konto Geld im Auftrag zweier Vertragspartner liegt. Ob RS0107960 die Fassung vor dem ZVG (BGBl I 2013/50, genannt in RS0130821) meint, ist nicht geprüft; das Modell überträgt sie nicht auf § 905 Abs 2. **RS0017608, RS0017555, RS0017547** (je gelesen): Fremdwährung (siehe `ABGB.Geldschuld`).

## Spannungen

* § 904 Satz 1 beginnt: „Ist keine gewisse Zeit für die Erfüllung des Vertrages bestimmt worden“; ob „bestimmt“ nur die Vereinbarung oder auch Gesetz und Natur der Leistung meint, sagt der Wortlaut nicht. Siehe den Eintrag unten.
* § 904: Die Sätze werden in der Rechtsprechung durch römische Zahlen oder „Satz 3“ gezählt (RS0017598: „§ 904 Satz 3 ABGB“); der RIS-Text führt den Paragraphen als einen Absatz mit vier Sätzen. Das Modell zählt nicht nach Sätzen, sondern nach dem Fall (Zeit bestimmt, Willkür vorbehalten, Möglichkeit und Thunlichkeit versprochen).
* § 905 Abs 1: „am Orte der Niederlassung“ nennt keinen Zeitpunkt wie beim Wohnsitz („zur Zeit des Vertragsabschlusses“); das Modell nimmt die Niederlassung als Eingabe (`Schuldnerorte.niederlassung`) und trifft keine Aussage dazu, ob spätere Verlegung zählt.

### § 904: Fälligkeit nach Gesetz oder Natur der Leistung vor „ohne unnöthigen Aufschub“
**Art:** Ergänzung

**Wortlaut:** § 904 „Ist keine gewisse Zeit für die Erfüllung des Vertrages bestimmt worden; so kann sie sogleich, nähmlich ohne unnöthigen Aufschub, gefordert werden.“ (`NOR12018628`)

**Rechtsprechung:** OGH RS0123392: »Die Fälligkeit richtet sich primär nach (ausdrücklicher oder konkludenter) Vereinbarung, wobei der Vertragszweck eine maßgebende Rolle spielt, und nach Gesetz, subsidiär auch nach der Natur der Leistung. Erst bei Versagen dieser Bestimmungsgründe ist ‚ohne unnötigen Aufschub‘ zu leisten« (die inneren Anführungszeichen sind angepasst).

**Modell:** Beide Lesarten sind als `LesartZeit` geführt: Nach dem Wortlaut gilt „sogleich“, wenn die Parteien keine Zeit bestimmt haben; nach der Rechtsprechung auch dann nicht, wenn sich die Zeit aus dem Gesetz oder aus der Natur der Leistung ergibt. Sie weichen nur ab, wenn nichts vereinbart ist, aber Gesetz oder Natur eine Zeit ergeben (`lesarten_zeit_weichen_nur_ab`, `zeit_beispiele`).

## Befunde

* **§ 904: Ist die Zeit bestimmt, gilt sie; sonst kann die Leistung sogleich gefordert werden (`sogleich_wenn_nichts_bestimmt`); ist die Zeit der Willkür des Verpflichteten vorbehalten, ist bei vererblicher Pflicht der Tod abzuwarten, bei bloß persönlicher Pflicht setzt der Richter die Zeit nach Billigkeit fest (`willkuer_vererblich_erben`, `willkuer_persoenlich_richter`); dasselbe gilt für ‚nach Möglichkeit oder Thunlichkeit‘ (`moeglichkeit_richter`).** Alle Ausgänge in `zeit_beispiele`.
* **§ 904 (Rechtsprechung): Ohne bestimmte Zeit tritt der Verzug erst mit der Mahnung ein (`verzug_erst_mit_mahnung`); ist die Zeit bestimmt, sagt der Rechtssatz dazu nichts (`bestimmt_nicht_erfasst`).**
* **§ 905 Abs 1: Ist ein Ort aus Verabredung, Natur oder Zweck bestimmbar, gilt er; sonst der Wohnsitz des Schuldners zur Zeit des Vertragsabschlusses, bei einer im Unternehmensbetrieb entstandenen Verbindlichkeit die Niederlassung (`ort_bestimmt_geht_vor`, `wohnsitz_bei_abschluss`, `niederlassung_im_betrieb`); ein späterer Umzug ändert den Ort nicht (`umzug_aendert_nicht`).**
* **§ 905 Abs 2: Die bloße Übernahme der Versendungskosten durch den Schuldner macht den Zielort nicht zum Erfüllungsort (`kostenuebernahme_allein_aendert_nichts`).**
* **§ 905 Abs 3: Die Gefahr geht mit der Übergabe an den Gläubiger über, wenn die Sache mit dessen Willen an einen anderen Ort als den Erfüllungsort übersendet wurde; vorher oder ohne seinen Willen sagt § 905 Abs 3 nichts (`gefahr_mit_uebergabe`, `gefahr_vor_uebergabe_nicht_erfasst`, `gefahr_ohne_willen_nicht_erfasst`).**

**Annahmen:** (1) Ob eine Zeit bestimmt ist, ob der Schuldner die Zeit seiner Willkür vorbehalten oder „nach Möglichkeit“ versprochen hat, ob die Pflicht vererblich ist, ob eine Mahnung vorliegt, ob die Verbindlichkeit im Unternehmensbetrieb entstanden ist und ob die Übersendung mit Willen des Gläubigers geschah, sind Tatsachen und Eingaben. (2) Orte und Zeitpunkte sind Zahlen (Kennzahl des Ortes, Tag); wie sie festgestellt werden, steht nicht im Modell. (3) „Ohne unnöthigen Aufschub“, Billigkeit und die „angemessene“ Zeit sind Wertungen oder Ermessen und werden nicht berechnet. (4) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 904: Die Verweisung auf §§ 704 bis 706 (Zeitbestimmung bei letzten Anordnungen), die Festsetzung der Zeit durch den Richter, Stundung (RS0017554, RS0017597), Fälligkeit bei Darlehen und Entgelt (RS0017622, RS0017592), Tunlichkeit und Möglichkeit im Einzelnen (RS0017714, RS0017709, RS0017626).
* § 905: Abs 1 Satz 2 (Maß und Gewicht richten sich nach dem Ort der Erfüllung; reine Verweisung), die Bestimmung des Ortes aus Natur oder Zweck des Geschäftes im Einzelnen, Holschuld, Bringschuld und Schickschuld, Gerichtsstand des Erfüllungsortes (RS0017635), Übergabe nach § 429.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 904, 905 ABGB, OGH RS0123392, RS0017614, RS0017598 | `sogleich_wenn_nichts_bestimmt`, `lesarten_zeit_weichen_nur_ab`, `verzug_erst_mit_mahnung`, `gefahr_mit_uebergabe`

namespace AustrianLawLean.ABGB.ErfuellungZeitOrt

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Erfüllungszeit (§ 904 ABGB) -/

/-- Wann die Erfüllung gefordert werden kann. -/
inductive Erfuellungszeit where
  /-- Die vereinbarte (bestimmte) Zeit. -/
  | bestimmt
  /-- „sogleich, nähmlich ohne unnöthigen Aufschub“. -/
  | sogleich
  /-- Bei vorbehaltener Willkür und vererblicher Pflicht: der Tod des Verpflichteten ist abzuwarten, man hält sich an die Erben. -/
  | todAbwartenErben
  /-- Der Richter setzt die Erfüllungszeit nach Billigkeit fest. -/
  | richterNachBilligkeit
  deriving DecidableEq, Repr

/-- Lesart zur Frage, wann ‚keine gewisse Zeit bestimmt‘ ist. -/
inductive LesartZeit where
  /-- Nur der Wortlaut: bestimmt ist, was die Parteien vereinbart haben. -/
  | wortlaut
  /-- Mit RS0123392: auch was sich aus Gesetz oder Natur der Leistung ergibt. -/
  | mitGesetzUndNatur
  deriving DecidableEq, Repr

/-- Die Lage zu § 904. Keine Voreinstellungen. -/
structure Zeitlage where
  /-- Die Parteien haben (ausdrücklich oder stillschweigend) eine Zeit bestimmt. -/
  vereinbart : Bool
  /-- Eine Zeit ergibt sich aus dem Gesetz. -/
  ausGesetz : Bool
  /-- Eine Zeit ergibt sich aus der Natur der Leistung. -/
  ausNaturDerLeistung : Bool
  /-- Der Verpflichtete hat die Erfüllungszeit seiner Willkür vorbehalten. -/
  willkuerVorbehalten : Bool
  /-- Der Verpflichtete hat die Erfüllung ‚nach Möglichkeit oder Thunlichkeit‘ versprochen. -/
  nachMoeglichkeitVersprochen : Bool
  /-- Die Pflicht ist vererblich (nicht bloß persönlich). -/
  vererblich : Bool
  deriving DecidableEq, Repr

/-- Ist eine Zeit bestimmt, in der Lesart `l`? -/
def Zeitlage.zeitBestimmt (l : LesartZeit) (z : Zeitlage) : Bool :=
  match l with
  | .wortlaut => z.vereinbart
  | .mitGesetzUndNatur => z.vereinbart || z.ausGesetz || z.ausNaturDerLeistung

/-- § 904: Ist eine Zeit bestimmt, gilt sie. Sonst kann die Erfüllung sogleich gefordert werden. Hat der Verpflichtete die Zeit seiner Willkür
    vorbehalten, ist bei vererblicher Pflicht der Tod abzuwarten, bei bloß persönlicher Pflicht setzt der Richter die Zeit nach Billigkeit fest;
    letzteres gilt auch bei ‚nach Möglichkeit oder Thunlichkeit‘. -/
def Zeitlage.zeit (l : LesartZeit) (z : Zeitlage) : Erfuellungszeit :=
  if z.zeitBestimmt l then .bestimmt
  else if z.willkuerVorbehalten then (if z.vererblich then .todAbwartenErben else .richterNachBilligkeit)
  else if z.nachMoeglichkeitVersprochen then .richterNachBilligkeit
  else .sogleich

/-- **Befund (§ 904 Satz 1):** Ist nichts bestimmt und nichts vorbehalten, kann die Leistung sogleich gefordert werden. -/
theorem sogleich_wenn_nichts_bestimmt (l : LesartZeit) (v : Bool) :
    Zeitlage.zeit l ⟨false, false, false, false, false, v⟩ = .sogleich := by
  cases l <;> simp [Zeitlage.zeit, Zeitlage.zeitBestimmt]

/-- **Befund (§ 904 Satz 2):** Bei vorbehaltener Willkür und vererblicher Pflicht ist der Tod abzuwarten. -/
theorem willkuer_vererblich_erben (l : LesartZeit) :
    Zeitlage.zeit l ⟨false, false, false, true, false, true⟩ = .todAbwartenErben := by
  cases l <;> simp [Zeitlage.zeit, Zeitlage.zeitBestimmt]

/-- **Befund (§ 904 Satz 2):** Bei vorbehaltener Willkür und bloß persönlicher Pflicht setzt der Richter die Zeit nach Billigkeit fest. -/
theorem willkuer_persoenlich_richter (l : LesartZeit) :
    Zeitlage.zeit l ⟨false, false, false, true, false, false⟩ = .richterNachBilligkeit := by
  cases l <;> simp [Zeitlage.zeit, Zeitlage.zeitBestimmt]

/-- **Befund (§ 904 Satz 3):** Bei ‚nach Möglichkeit oder Thunlichkeit‘ setzt der Richter die Zeit nach Billigkeit fest (auch bei vererblicher Pflicht). -/
theorem moeglichkeit_richter (l : LesartZeit) (v : Bool) :
    Zeitlage.zeit l ⟨false, false, false, false, true, v⟩ = .richterNachBilligkeit := by
  cases l <;> simp [Zeitlage.zeit, Zeitlage.zeitBestimmt]

/-- **Befund (Lesarten zu § 904):** Die Lesarten weichen nur ab, wenn nichts vereinbart ist, aber das Gesetz oder die Natur der Leistung eine Zeit ergibt. -/
theorem lesarten_zeit_weichen_nur_ab (z : Zeitlage)
    (h : Zeitlage.zeit .wortlaut z ≠ Zeitlage.zeit .mitGesetzUndNatur z) :
    z.vereinbart = false ∧ (z.ausGesetz = true ∨ z.ausNaturDerLeistung = true) := by
  obtain ⟨a, b, c, d, e, f⟩ := z
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> simp_all [Zeitlage.zeit, Zeitlage.zeitBestimmt]

/-- Beispiele (alle Ausgänge): Vereinbart: bestimmt. Nichts vereinbart, aber das Gesetz ergibt eine Zeit: im Wortlaut sogleich, mit der Rechtsprechung
    bestimmt. Willkür vorbehalten: nach Vererblichkeit Erben oder Richter. -/
theorem zeit_beispiele :
    Zeitlage.zeit .wortlaut ⟨true, false, false, false, false, false⟩ = .bestimmt ∧
    Zeitlage.zeit .wortlaut ⟨false, true, false, false, false, false⟩ = .sogleich ∧
    Zeitlage.zeit .mitGesetzUndNatur ⟨false, true, false, false, false, false⟩ = .bestimmt ∧
    Zeitlage.zeit .wortlaut ⟨false, false, false, true, false, true⟩ = .todAbwartenErben ∧
    Zeitlage.zeit .wortlaut ⟨false, false, false, true, false, false⟩ = .richterNachBilligkeit := by
  decide

/-- Verzug bei unbestimmter Zeit (Rechtsprechung RS0017614). -/
inductive Verzug904 where
  /-- Der Verzug ist eingetreten. -/
  | eingetreten
  /-- Der Verzug ist (noch) nicht eingetreten. -/
  | nichtEingetreten
  /-- Die Zeit ist bestimmt: RS0017614 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Rechtsprechungssatz (RS0017614): Ist die Zahlungsfrist oder der Zahlungstag nicht bestimmt, tritt der Verzug erst ein, wenn der Gläubiger gemahnt hat. -/
def verzug904 (zeitBestimmt gemahnt : Bool) : Verzug904 :=
  if zeitBestimmt then .nichtErfasst
  else if gemahnt then .eingetreten else .nichtEingetreten

/-- **Rechtsprechungssatz (RS0017614):** Ohne bestimmte Zeit tritt der Verzug genau mit der Mahnung ein. -/
theorem verzug_erst_mit_mahnung (g : Bool) : verzug904 false g = .eingetreten ↔ g = true := by
  cases g <;> simp [verzug904]

/-- **Befund (RS0017614):** Ist die Zeit bestimmt, trifft der Rechtssatz keine Aussage, gleich wie die Mahnung steht. -/
theorem bestimmt_nicht_erfasst (g : Bool) : verzug904 true g = .nichtErfasst := by
  simp [verzug904]

/-! ## Erfüllungsort (§ 905 ABGB) -/

/-- Die Orte, aus denen § 905 Abs 1 wählt. Orte sind Kennzahlen (Annahme 2). -/
structure Schuldnerorte where
  /-- Wohnsitz des Schuldners zur Zeit des Vertragsabschlusses. -/
  wohnsitzBeiAbschluss : Nat
  /-- Wohnsitz des Schuldners zu einem späteren Zeitpunkt (zum Vergleich; für § 905 Abs 1 ohne Belang). -/
  wohnsitzSpaeter : Nat
  /-- Ort der Niederlassung des Schuldners. -/
  niederlassung : Nat
  deriving DecidableEq, Repr

/-- § 905 Abs 1 und 2: Der Erfüllungsort. `bestimmt`: der Ort, wenn er aus Verabredung, Natur oder Zweck des Geschäftes bestimmt werden kann (`none`, wenn nicht);
    `imBetrieb`: Die Verbindlichkeit entstand im Betrieb des gewerblichen oder geschäftlichen Unternehmens des Schuldners;
    `_kostenuebernahme`: Der Schuldner hat die Kosten der Versendung übernommen (Abs 2: ohne Einfluss auf den Ort). -/
def erfuellungsort (s : Schuldnerorte) (bestimmt : Option Nat) (imBetrieb _kostenuebernahme : Bool) : Nat :=
  match bestimmt with
  | some o => o
  | none => if imBetrieb then s.niederlassung else s.wohnsitzBeiAbschluss

/-- **Befund (§ 905 Abs 1):** Ein aus Verabredung, Natur oder Zweck bestimmbarer Ort geht vor. -/
theorem ort_bestimmt_geht_vor (s : Schuldnerorte) (o : Nat) (b k : Bool) : erfuellungsort s (some o) b k = o := by
  simp [erfuellungsort]

/-- **Befund (§ 905 Abs 1):** Sonst gilt der Wohnsitz des Schuldners zur Zeit des Vertragsabschlusses. -/
theorem wohnsitz_bei_abschluss (s : Schuldnerorte) (k : Bool) : erfuellungsort s none false k = s.wohnsitzBeiAbschluss := by
  simp [erfuellungsort]

/-- **Befund (§ 905 Abs 1):** Entstand die Verbindlichkeit im Betrieb des Unternehmens des Schuldners, gilt der Ort der Niederlassung. -/
theorem niederlassung_im_betrieb (s : Schuldnerorte) (k : Bool) : erfuellungsort s none true k = s.niederlassung := by
  simp [erfuellungsort]

/-- **Befund (§ 905 Abs 1):** Zieht der Schuldner nach dem Vertragsabschluss um, ändert das den Erfüllungsort nicht; maßgeblich ist der Wohnsitz bei Abschluss. -/
theorem umzug_aendert_nicht (w w' n : Nat) (k : Bool) :
    erfuellungsort ⟨w, w', n⟩ none false k = erfuellungsort ⟨w, w + 1, n⟩ none false k := by
  simp [erfuellungsort]

/-- **Befund (§ 905 Abs 2):** Die Übernahme der Versendungskosten durch den Schuldner allein ändert den Erfüllungsort nicht. -/
theorem kostenuebernahme_allein_aendert_nichts (s : Schuldnerorte) (b : Option Nat) (i : Bool) :
    erfuellungsort s b i true = erfuellungsort s b i false := by
  simp [erfuellungsort]

/-- Wer die Gefahr trägt (§ 905 Abs 3). -/
inductive Gefahr905 where
  /-- „geht mit dem Zeitpunkt der Übergabe (§ 429) an den Gläubiger über“. -/
  | glaeubiger
  /-- § 905 Abs 3 trifft keine Aussage (keine Übersendung mit Willen des Gläubigers an einen anderen Ort oder Übergabe noch nicht erfolgt). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 905 Abs 3: Wurde die Sache mit Willen des Gläubigers an einen anderen Ort als den Erfüllungsort übersendet, geht die Gefahr mit dem Zeitpunkt der Übergabe
    (§ 429) an den Gläubiger über. `uebergabeTag`: Tag der Übergabe, `stichtag`: der Tag, für den gefragt wird; die Gefahr liegt ab dem Tag der Übergabe beim Gläubiger. -/
def gefahr905 (mitWillenDesGlaeubigersUebersendet : Bool) (uebergabeTag stichtag : Nat) : Gefahr905 :=
  if mitWillenDesGlaeubigersUebersendet && uebergabeTag ≤ stichtag then .glaeubiger else .nichtErfasst

/-- **Befund (§ 905 Abs 3):** Ab dem Tag der Übergabe (einschließlich) trägt der Gläubiger die Gefahr. -/
theorem gefahr_mit_uebergabe (u s : Nat) (h : u ≤ s) : gefahr905 true u s = .glaeubiger := by
  simp [gefahr905, h]

/-- **Befund (§ 905 Abs 3), Grenze:** Am Tag vor der Übergabe trifft § 905 Abs 3 keine Aussage. -/
theorem gefahr_vor_uebergabe_nicht_erfasst (u s : Nat) (h : s < u) : gefahr905 true u s = .nichtErfasst := by
  have : ¬ u ≤ s := by omega
  simp [gefahr905, this]

/-- **Befund (§ 905 Abs 3):** Ohne den Willen des Gläubigers trifft § 905 Abs 3 keine Aussage. -/
theorem gefahr_ohne_willen_nicht_erfasst (u s : Nat) : gefahr905 false u s = .nichtErfasst := by
  simp [gefahr905]

/-- **Rechtsprechungssatz (RS0017614):** Ohne bestimmte Zeit und ohne Mahnung tritt der Verzug nicht ein. -/
theorem ohne_mahnung_kein_verzug : verzug904 false false = .nichtEingetreten := by
  decide

end AustrianLawLean.ABGB.ErfuellungZeitOrt
