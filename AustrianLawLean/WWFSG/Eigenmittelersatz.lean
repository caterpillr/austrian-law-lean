import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Eigenmittelersatzdarlehen für die geförderte Wiener Wohnung (§§ 17 bis 19 WWFSG)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Wiener Wohnbauförderungs- und
Wohnhaussanierungsgesetz (WWFSG; Gesetzesnummer 20000049) § 17 (`LWI40017125`), § 18 (`LWI40017126`), § 19 (`LWI40017127`),
alle in Kraft seit 1. Jänner 2025, dazu § 2 Z 12 (`LWI40017738`, Jungfamilie).

Zitate:
* **§ 17 Abs 1 WWFSG:** „Falls einem Mieter die Aufbringung des Finanzierungsbeitrages gemäß § 69 Abs. 1 erster und dritter
  Satz oder einem Wohnungseigentümer (Wohnungseigentumswerber) die Aufbringung der Eigenmittel gemäß § 8 auf Grund der
  finanziellen Leistungsfähigkeit, insbesondere nach dem Haushaltseinkommen und der Haushaltsgröße, nicht oder nur zum Teil
  zumutbar ist, kann ein Eigenmittelersatzdarlehen gewährt werden.“
* **§ 17 Abs 1a WWFSG:** „Personen, über deren Vermögen ein Verfahren nach der Insolvenzordnung eröffnet wurde und noch nicht
  aufgehoben ist, ist kein Eigenmittelersatzdarlehen zu gewähren.“
* **§ 17 Abs 3 WWFSG:** „Das angemessene Ausmaß der Wohnnutzfläche beträgt bei einer Person 50 m2 und erhöht sich für die erste
  im gemeinsamen Haushalt lebende Person um 20 m2, für jede weitere um je 15 m2. Bei Jungfamilien erfolgt die Berechnung des
  angemessenen Ausmaßes der Wohnnutzfläche in der Weise, daß der an Hand der Haushaltsgröße ermittelten Wohnnutzfläche 15 m2
  hinzugerechnet werden.“
* **§ 17 Abs 4 WWFSG:** „Im Falle der Überschreitung des angemessenen Ausmaßes der Wohnnutzfläche ist der Berechnung des
  Eigenmittelersatzdarlehens jener Teil der Eigenmittel zugrunde zu legen, der dem Verhältnis des angemessenen Ausmaßes zum
  tatsächlichen Ausmaß der Wohnnutzfläche entspricht.“
* **§ 18 Abs 1 WWFSG:** „Die Laufzeit des Eigenmittelersatzdarlehens beträgt maximal 25 Jahre. Das Laufzeitende darf nicht nach
  dem Ende des 25. Jahres nach Erstattung der Fertigstellungsanzeige gemäß § 128 Bauordnung für Wien, LGBl. für Wien Nr.
  11/1930, in der jeweils geltenden Fassung, liegen. Die Rückzahlungsbedingungen sind so festzusetzen, dass das
  Eigenmittelersatzdarlehen am Ende der Laufzeit vollständig getilgt ist. […] Zu diesem Zweck sind das Haushaltseinkommen und
  die Haushaltsgröße nach fünf und 15 Jahren nach Gewährung zu überprüfen.“
* **§ 18 Abs 3 Satz 1 WWFSG:** „Im Fall der Beendigung des Mietverhältnisses oder des Übergangs des Eigentums an der Wohnung
  ist das aushaftende Eigenmittelersatzdarlehen spätestens binnen acht Wochen nach Räumung des Mietgegenstandes oder nach
  Eigentumsübergang zurückzuerstatten.“
* **§ 19 Abs 1 WWFSG:** „Das Eigenmittelersatzdarlehen wird weiters sofort zur Gänze fällig, wenn 1. das
  Eigenmittelersatzdarlehen zu Unrecht empfangen wurde, 2. die Empfängerin oder der Empfänger des Eigenmittelersatzdarlehens
  kein Recht mehr an der geförderten Wohnung hat oder diese nicht im Sinne des § 11 Abs. 1 Z 1 benützt, 3. sowohl der auf die
  Wohnung entfallende Anteil des Förderungsdarlehens des Landes gekündigt oder zurückgezahlt wurde als auch ein allenfalls
  gewährter Baukostenzuschuss zurückbezahlt wurde, 4. ein Kündigungsgrund gemäß § 13 Abs. 2 Z 1 und 3 vorliegt, 5. bei der nach
  fünf und 15 Jahren stattfindenden Überprüfung des Haushaltseinkommens und der Haushaltsgröße (§ 18 Abs. 1 und 2) der
  Aufforderung zum Nachweis der Förderungswürdigkeit nicht entsprochen wird oder 6. über das Vermögen der Wohnungsmieterin oder
  des Wohnungsmieters oder der Wohnungseigentümerin oder des Wohnungseigentümers ein Verfahren nach der Insolvenzordnung
  eröffnet wird.“
* **§ 19 Abs 2 WWFSG:** „Das Eigenmittelersatzdarlehen ist unter Einhaltung einer Kündigungsfrist von mindestens sechs Monaten
  zu kündigen, wenn der Schuldner nach schriftlicher Mahnung trotz Gewährung einer angemessenen Frist ohne Vorliegen
  triftiger Gründe seinen Zahlungsverpflichtungen aus dem Vertrag über das Eigenmittelersatzdarlehen nicht nachkommt.“
* **§ 19 Abs 3 WWFSG:** „Wird das Eigenmittelersatzdarlehen zur Gänze fällig, sind in den Fällen des Abs. 1 ab Eintritt des
  Fälligstellungsgrundes und in den Fällen des Abs. 2 vom Eintritt des Kündigungsgrundes an Zinsen in Höhe von 4 vH pro Jahr zu
  verrechnen.“
* **§ 2 Z 12 WWFSG:** „als Jungfamilie eine eheliche, eine eingetragene partnerschaftliche oder in wirtschaftlicher Hinsicht
  ähnlich einer Ehe oder einer eingetragenen Partnerschaft eingerichtete Haushaltsgemeinschaft mit oder ohne Kinder sowie allein
  erziehende Elternteile mit Kindern, in der noch kein Mitglied das 40. Lebensjahr vollendet hat;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Was modelliert ist

* **Wann kann ein Eigenmittelersatzdarlehen gewährt werden** (`voraussetzung`): Ausschluss bei offenem Insolvenzverfahren
  (Abs 1a, feststehend), sonst Wertung der Zumutbarkeit nach Abs 1. Das Ergebnis `gewaehrbar` heißt: Die Voraussetzung des
  Abs 1 liegt vor; ob und wie viel gewährt wird („kann“), ist Sache der Behörde.
* **Angemessene Wohnnutzfläche** (`angemesseneFlaeche`, Abs 3) und **Berechnungsgrundlage bei zu großer Wohnung**
  (`berechnungsgrundlage`, Abs 4).
* **Fristen** (`laufzeitEndeZulaessig`, `pruefzeitpunkte`, `rueckzahlungsfrist`, `rueckzahlungRechtzeitig`): Höchstlaufzeit,
  Überprüfung nach fünf und 15 Jahren, acht Wochen nach Räumung.
* **Sofortige Fälligkeit** (`faelligkeit`, Abs 1 Z 1 bis 6) als Kleene-Wertung; **Zinsen** bei Fälligstellung (`jahreszinsen`).

## Rechtsprechung

Abgefragt (RIS): Suchwort „Eigenmittelersatzdarlehen“ bei der Justiz ein Rechtssatz (RS0114791, OGH 5 Ob 323/00m, zu § 17 Abs 4
WGG und der Eigenmittelersatz-Verordnung, nicht zum WWFSG), beim VwGH ein Rechtssatz aus 1978 (zum Wohnbauförderungsgesetz
1968), bei den Landesverwaltungsgerichten 16 Treffer (Wiener Landesverwaltungsgericht, 2014 bis 2023; Normenzeilen aller Treffer gesichtet, die Stellen
zu § 17 Abs 3 und 4 in VGW-241/030/RP06/2053/2017 gelesen: Die Entscheidungen betreffen die Wohnbeihilfe und nehmen die
angemessene Wohnnutzfläche des § 17 Abs 3 als Maßstab, auch unter Hinweis auf VwGH 2010/05/0069, nicht das Eigenmittelersatzdarlehen); die Norm `Wohnbauförderungs- und
WohnhaussanierungsG Wr 1989 §17` ergab beim VwGH einen Rechtssatz (2001/05/1156, zur Wohnbeihilfe und ÖNORM B 1600), zu §§ 18
und 19 keinen Treffer, bei der Justiz keinen. Zu den hier modellierten Regeln hat die Abfrage keinen Rechtssatz ergeben.

## Befunde

* **Je größer die Wohnung über dem angemessenen Ausmaß, desto kleiner die Berechnungsgrundlage**
  (`berechnungsgrundlage_fallend`, `berechnungsgrundlage_le`): Sie ist nie größer als die Eigenmittel, bleibt bis zum angemessenen
  Ausmaß unverändert (`berechnungsgrundlage_angemessen`) und fällt darüber mit der tatsächlichen Fläche.
* **Abgerundet auf den Cent** (`berechnungsgrundlage_obergrenze`): Das Gesetz nennt keine Rundung; das Modell rundet auf einen
  ganzen Cent ab (Lesart) und beweist, dass das Ergebnis mal tatsächliche Fläche höchstens Eigenmittel mal angemessene Fläche ist.
* **Angemessene Flächen** (`flaeche_beispiele`): 50, 70, 85, 100 m² für eine bis vier Personen, mit Jungfamilie je 15 m² mehr (die Jungfamilie hat nach § 2 Z 12
  mindestens zwei Personen; die Funktion prüft das nicht);
  die Fläche wächst mit der Haushaltsgröße (`flaeche_mono`).
* **Offen bleibt offen, Feststehendes schlägt offen** (`faelligkeit_feststehend_schlaegt_offen`, `faelligkeit_mono`): Ist
  ein Fälligstellungsgrund der Tatsachen (Z 2 erste Alternative, Z 3, 5, 6) gegeben, ist das Darlehen fällig, auch wenn die Wertungen der Z 1, 2 und 4
  offen sind; keine Entscheidung einer Wertung macht ein entschiedenes Ergebnis anders.
* **Acht Wochen sind 56 Tage** (`rueckzahlung_grenze`): Am 56. Tag nach der Räumung ist die Rückzahlung noch rechtzeitig, am
  57. nicht mehr (Lesart zur Fristberechnung, siehe unten).
* **Insolvenz schließt aus und macht fällig** (`insolvenz_schliesst_aus`, `insolvenz_macht_faellig`): Ein offenes
  Insolvenzverfahren schließt eine Gewährung aus (Abs 1a) und macht ein bestehendes Darlehen fällig (§ 19 Abs 1 Z 6).

**Lesarten und Annahmen:** (1) *Lesart:* Fristen nach Jahren, Monaten und Wochen enden an dem Tag, der dem Anfangstag
entspricht (§ 902 Abs 2, § 903 ABGB; so `Datum.plusJahre`, `Datum.plusTage`). Die „25 Jahre“ ab Gewährung und „nach dem Ende des
25. Jahres nach Erstattung der Fertigstellungsanzeige“ sind danach der Tag, der 25 Jahre nach dem Gewährungstag bzw. dem Tag der
Fertigstellungsanzeige liegt. Ob „Ende des 25. Jahres“ so zu lesen ist, ist nicht ausdrücklich geregelt. (2) *Lesart:* Die
Eigenmittel und die Berechnungsgrundlage in Abs 4 sind Beträge in Cent, die Rundung ist abgerundet. (3) *Annahme:* Die
Jungfamilie (§ 2 Z 12) ist eine Tatsache (Eingabe), nicht modelliert. (4) *Lesart:* In Abs 3 zählen die „erste im gemeinsamen
Haushalt lebende Person“ und „jede weitere“ zusätzlich zur ersten Person (also 70 m² bei zwei Personen); eine Haushaltsgröße 0
wird wie eine Person behandelt. (5) Die Zinsen nach Abs 3 stehen als Jahresbetrag (`jahreszinsen`), abgerundet auf einen Cent; die Zählung der Tage
innerhalb eines Jahres und die Zinseszinsen sind nicht modelliert.

## Nicht modelliert

* Die Höhe des Eigenmittelersatzdarlehens im Einzelnen (Zumutbarkeit der Aufbringung, Staffel nach Einkommen und Haushaltsgröße,
  Verzinsung und Rückzahlungsraten): nach § 19a WWFSG durch Verordnung der Landesregierung bestimmt, nicht gelesen.
* Das Eigenmittelersatzdarlehen für nachfolgende Mieter und Eigentümer mit „Abwohnungsfaktor von 1 vH pro Jahr“ (§ 18 Abs 2): Das
  Gesetz nennt den Bezugsbetrag des Abwohnens nicht, das Modul nimmt keine Lesart an. Ebenso die Rückzahlung nach Mietrechtsfortsetzung
  im Todesfall und Abtretung des Mietrechts (§ 18 Abs 3 Satz 2).
* Der Kündigungsgrund nach § 13 Abs 2 Z 1 und 3 im Einzelnen (Abs 1 Z 4; hier eine Wertung), die Wertung „zu Unrecht empfangen“ und
  „nicht im Sinne des § 11 Abs 1 Z 1 benützt“, Kündigung nach Zahlungsverzug (Abs 2) außer der Mindestfrist, Solidarhaftung
  (§ 17 Abs 5 Satz 1).
* § 17 Abs 2 (Bedachtnahme auf das angemessene Ausmaß der Wohnnutzfläche bei der Bemessung): setzen Abs 3 und 4 um und sind dort modelliert; der
  Absatz selbst hat keinen eigenen Inhalt. § 18 Abs 1 Satz 3 und 4 (Tilgung bis zum Laufzeitende, Vertragsklausel über frühere
  Rückforderung): nicht modelliert; nur Satz 1, 2 und 5 (Prüfzeitpunkte).
* Die Abtretung der Rückforderungsansprüche an das Land (§ 17 Abs 5 Satz 2) steht im Modul `WWFSG.Finanzierungsbeitrag`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WWFSG.Eigenmittelersatz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## Voraussetzung (Abs 1 und 1a) -/

/-- Ergebnis der Prüfung, ob ein Eigenmittelersatzdarlehen in Betracht kommt (§ 17 Abs 1 und 1a WWFSG). -/
inductive Voraussetzung where
  /-- Abs 1a: Ein Insolvenzverfahren ist eröffnet und nicht aufgehoben, es wird kein Darlehen gewährt. -/
  | ausgeschlossenInsolvenz
  /-- Abs 1 verneint: Die Aufbringung ist zumutbar. -/
  | aufbringungZumutbar
  /-- Abs 1 erfüllt: Die Aufbringung ist nicht oder nur zum Teil zumutbar, ein Darlehen „kann“ gewährt werden (Ermessen und
      Höhe nicht modelliert). -/
  | gewaehrbar
  /-- Die Zumutbarkeit ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und 1a WWFSG: `insolvenz` ist ein Insolvenzverfahren, das eröffnet und nicht aufgehoben ist; `nichtZumutbar` ist
    die Wertung, ob die Aufbringung auf Grund der finanziellen Leistungsfähigkeit nicht oder nur zum Teil zumutbar ist
    (ja = nicht zumutbar). Der Ausschluss nach Abs 1a (Tatsache) geht der offenen Wertung voraus. -/
def voraussetzung (insolvenz : Bool) (nichtZumutbar : Wertung) : Voraussetzung :=
  if insolvenz then .ausgeschlossenInsolvenz
  else match nichtZumutbar with
    | .ja => .gewaehrbar
    | .nein => .aufbringungZumutbar
    | .offen => .offen

/-- Ein flacher Ergebnistyp: offen ist `Voraussetzung.offen`. -/
instance : Verfeinerbar Voraussetzung := Verfeinerbar.flach Voraussetzung.offen

/-- **Satz (Monotonie):** Entscheidet man die Wertung der Zumutbarkeit, ändert das ein entschiedenes Ergebnis nicht. -/
theorem voraussetzung_monoton (insolvenz : Bool) :
    Monoton (fun w : Wertung => voraussetzung insolvenz w) := by
  intro w w' h
  have h' : w = Wertung.offen ∨ w = w' := h
  change voraussetzung insolvenz w = Voraussetzung.offen ∨ voraussetzung insolvenz w = voraussetzung insolvenz w'
  rcases h' with rfl | rfl
  · cases insolvenz <;> simp [voraussetzung]
  · right; rfl

/-- **Satz (Insolvenz schließt aus):** Bei offenem Insolvenzverfahren wird kein Eigenmittelersatzdarlehen gewährt, gleich, wie die
    Zumutbarkeit ausfällt. -/
theorem insolvenz_schliesst_aus (w : Wertung) : voraussetzung true w = .ausgeschlossenInsolvenz := by
  cases w <;> rfl

/-- **Satz (Ausgänge):** Jeder Ausgang der Voraussetzung wird erreicht. -/
theorem voraussetzung_ausgaenge :
    voraussetzung false .ja = .gewaehrbar ∧ voraussetzung false .nein = .aufbringungZumutbar ∧
    voraussetzung false .offen = .offen ∧ voraussetzung true .offen = .ausgeschlossenInsolvenz := by decide

/-! ## Angemessene Wohnnutzfläche (Abs 3 und 4) -/

/-- § 17 Abs 3 WWFSG: Angemessenes Ausmaß der Wohnnutzfläche in Quadratmetern bei `n` Personen im gemeinsamen Haushalt: 50 für die
    erste, 20 mehr für die zweite, je 15 mehr für jede weitere; bei einer Jungfamilie (§ 2 Z 12) 15 mehr. -/
def angemesseneFlaeche (n : Nat) (jungfamilie : Bool) : Nat :=
  (if n ≤ 1 then 50 else 70 + 15 * (n - 2)) + (if jungfamilie then 15 else 0)

/-- § 17 Abs 3: 50, 70, 85, 100 m² für eine bis vier Personen, mit Jungfamilie (mindestens zwei Personen, § 2 Z 12) 85, 100, 115. -/
theorem flaeche_beispiele :
    angemesseneFlaeche 1 false = 50 ∧ angemesseneFlaeche 2 false = 70 ∧ angemesseneFlaeche 3 false = 85 ∧
    angemesseneFlaeche 4 false = 100 ∧ angemesseneFlaeche 2 true = 85 ∧ angemesseneFlaeche 3 true = 100 ∧
    angemesseneFlaeche 4 true = 115 := by decide

/-- **Satz (Fläche wächst mit der Haushaltsgröße):** Eine größere Haushaltsgröße hat nie ein niedrigeres angemessenes
    Ausmaß. -/
theorem flaeche_mono (n m : Nat) (j : Bool) (h : n ≤ m) : angemesseneFlaeche n j ≤ angemesseneFlaeche m j := by
  unfold angemesseneFlaeche
  split <;> split <;> split <;> omega

/-- § 17 Abs 4 WWFSG: Berechnungsgrundlage des Eigenmittelersatzdarlehens in Cent: bei Überschreitung des angemessenen Ausmaßes
    (`angemessen < tatsaechlich`) der Teil der Eigenmittel, der dem Verhältnis `angemessen / tatsaechlich` entspricht
    (abgerundet auf einen Cent, Lesart (2)), sonst die Eigenmittel. -/
def berechnungsgrundlage (eigenmittel angemessen tatsaechlich : Nat) : Nat :=
  if angemessen < tatsaechlich then eigenmittel * angemessen / tatsaechlich else eigenmittel

/-- **Satz (bis zum angemessenen Ausmaß voll):** Ist die Wohnung nicht größer als angemessen, sind es alle Eigenmittel. -/
theorem berechnungsgrundlage_angemessen (e a t : Nat) (h : t ≤ a) : berechnungsgrundlage e a t = e := by
  unfold berechnungsgrundlage
  simp [Nat.not_lt.mpr h]

/-- **Satz (nie mehr als die Eigenmittel):** Die Berechnungsgrundlage übersteigt die Eigenmittel nie. -/
theorem berechnungsgrundlage_le (e a t : Nat) : berechnungsgrundlage e a t ≤ e := by
  unfold berechnungsgrundlage
  split
  · rename_i h
    calc e * a / t ≤ e * t / t := Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.le_of_lt h))
      _ = e := Nat.mul_div_cancel _ (by omega)
  · exact Nat.le_refl _

/-- **Satz (Obergrenze durch die Rundung):** Das abgerundete Ergebnis mal tatsächliche Fläche ist höchstens Eigenmittel mal angemessene
    Fläche: Es wird nie mehr zugrunde gelegt, als das Verhältnis ergibt. -/
theorem berechnungsgrundlage_obergrenze (e a t : Nat) (h : a < t) :
    berechnungsgrundlage e a t * t ≤ e * a := by
  unfold berechnungsgrundlage
  simp only [h, ite_true]
  exact Nat.div_mul_le_self _ _

/-- **Satz (je größer, desto weniger):** Bei einer Überschreitung des angemessenen Ausmaßes fällt die Berechnungsgrundlage nicht,
    wenn die tatsächliche Fläche kleiner wird, und steigt nie, wenn sie wächst. -/
theorem berechnungsgrundlage_fallend (e a t t' : Nat) (ha : a < t) (h : t ≤ t') :
    berechnungsgrundlage e a t' ≤ berechnungsgrundlage e a t := by
  unfold berechnungsgrundlage
  have ha' : a < t' := by omega
  simp only [ha, ha', ite_true]
  exact Nat.div_le_div_left h (by omega)

/-- **Satz (Beispiel, beidseitig):** Eigenmittel 20 000 Euro, angemessen 70 m²: bei 70 m² tatsächlich voll (20 000 Euro), bei
    71 m² genau 20 000 · 70 / 71 = 19 718,30 Euro (abgerundet auf den Cent), bei 140 m² die Hälfte, 10 000 Euro. -/
theorem berechnungsgrundlage_beispiele :
    berechnungsgrundlage 2000000 70 70 = 2000000 ∧ berechnungsgrundlage 2000000 70 71 = 1971830 ∧
    berechnungsgrundlage 2000000 70 140 = 1000000 := by decide

/-! ## Fristen (Abs 1 und Abs 3) -/

/-- § 18 Abs 1 Satz 1 und 2 WWFSG: Ist das Laufzeitende zulässig? Es darf nicht nach dem Tag liegen, der 25 Jahre nach der
    Gewährung liegt (Satz 1), und nicht nach dem Tag, der 25 Jahre nach der Fertigstellungsanzeige liegt (Satz 2). Lesart (1). -/
def laufzeitEndeZulaessig (gewaehrung fertigstellung ende : Datum) : Bool :=
  Datum.le ende (Datum.plusJahre gewaehrung 25) && Datum.le ende (Datum.plusJahre fertigstellung 25)

/-- § 18 Abs 1 letzter Satz WWFSG: Haushaltseinkommen und Haushaltsgröße werden nach fünf und nach 15 Jahren nach der Gewährung
    überprüft: die beiden Tage (Lesart (1)). -/
def pruefzeitpunkte (gewaehrung : Datum) : Datum × Datum :=
  (Datum.plusJahre gewaehrung 5, Datum.plusJahre gewaehrung 15)

/-- § 18 Abs 3 Satz 1 WWFSG: Letzter Tag der Rückzahlungsfrist: acht Wochen (56 Tage) nach der Räumung des Mietgegenstandes
    oder nach dem Eigentumsübergang (Lesart (1)). -/
def rueckzahlungsfrist (stichtag : Datum) : Datum := Datum.plusTage stichtag 56

/-- § 18 Abs 3 Satz 1 WWFSG: Ist die Rückzahlung am Tag `zahlung` noch rechtzeitig (spätestens binnen acht Wochen)? -/
def rueckzahlungRechtzeitig (stichtag zahlung : Datum) : Bool := Datum.le zahlung (rueckzahlungsfrist stichtag)

/-- § 19 Abs 2 WWFSG: Die Kündigungsfrist beträgt mindestens sechs Monate. Ausgewiesen: Die Funktion bildet nur die Zahl ab. -/
def kuendigungsfristZulaessig (monate : Nat) : Bool := decide (6 ≤ monate)

/-- Beispieldaten: Gewährung am 15. März 2027, Fertigstellungsanzeige am 10. Mai 2026. -/
def gewaehrung : Datum := ⟨2027, 3, 15⟩
/-- Tag der Fertigstellungsanzeige im Beispiel. -/
def fertigstellung : Datum := ⟨2026, 5, 10⟩

/-- **Satz (Laufzeitende, beidseitig):** Mit Gewährung am 15. März 2027 und Fertigstellungsanzeige am 10. Mai 2026 darf das
    Laufzeitende höchstens der 10. Mai 2051 sein (die Fertigstellung greift früher als die Gewährung, 15. März 2052); ein Tag
    später ist es nicht mehr zulässig. -/
theorem laufzeitende_grenze :
    laufzeitEndeZulaessig gewaehrung fertigstellung ⟨2051, 5, 10⟩ = true ∧
    laufzeitEndeZulaessig gewaehrung fertigstellung ⟨2051, 5, 11⟩ = false := by decide

/-- **Satz (die frühere der beiden Grenzen gilt):** Liegt die Fertigstellungsanzeige nach der Gewährung (30. Jänner 2030),
    bindet die Grenze von 25 Jahren ab Gewährung (15. März 2052, der Tag danach nicht mehr); liegt sie weit davor (1. Jänner 2020),
    bindet die Grenze ab Fertigstellungsanzeige (1. Jänner 2045, der Tag danach nicht mehr). -/
theorem laufzeitende_fruehere_grenze :
    laufzeitEndeZulaessig gewaehrung ⟨2030, 1, 30⟩ ⟨2052, 3, 15⟩ = true ∧
    laufzeitEndeZulaessig gewaehrung ⟨2030, 1, 30⟩ ⟨2052, 3, 16⟩ = false ∧
    laufzeitEndeZulaessig gewaehrung ⟨2020, 1, 1⟩ ⟨2045, 1, 1⟩ = true ∧
    laufzeitEndeZulaessig gewaehrung ⟨2020, 1, 1⟩ ⟨2045, 1, 2⟩ = false := by decide

/-- **Satz (Überprüfung):** Gewährung am 15. März 2027: Überprüfung am 15. März 2032 und am 15. März 2042. -/
theorem pruefzeitpunkte_beispiel : pruefzeitpunkte gewaehrung = (⟨2032, 3, 15⟩, ⟨2042, 3, 15⟩) := by decide

/-- **Satz (Rückzahlungsfrist, beidseitig):** Räumung am 30. Juni 2026: Die Rückzahlung ist am 25. August 2026 (56. Tag) noch
    rechtzeitig, am 26. August nicht mehr. Lesart (1): Der Tag der Räumung wird nicht mitgezählt. -/
theorem rueckzahlung_grenze :
    rueckzahlungRechtzeitig ⟨2026, 6, 30⟩ ⟨2026, 8, 25⟩ = true ∧
    rueckzahlungRechtzeitig ⟨2026, 6, 30⟩ ⟨2026, 8, 26⟩ = false := by decide

/-- **Satz (Kündigungsfrist, beidseitig):** Sechs Monate genügen, fünf nicht. -/
theorem kuendigungsfrist_grenze : kuendigungsfristZulaessig 6 = true ∧ kuendigungsfristZulaessig 5 = false := by decide

/-! ## Sofortige Fälligkeit (§ 19 Abs 1) und Zinsen (Abs 3) -/

/-- Die Lage des Darlehens zu den sechs Gründen des § 19 Abs 1 WWFSG. Wertungen ohne Voreinstellung. -/
structure Lage where
  /-- Z 1: Das Darlehen wurde zu Unrecht empfangen (Wertung). -/
  zuUnrecht : Wertung
  /-- Z 2 erste Alternative: Die Empfängerin oder der Empfänger hat kein Recht mehr an der geförderten Wohnung (Tatsache). -/
  keinRechtMehr : Bool
  /-- Z 2 zweite Alternative: Die Wohnung wird nicht im Sinne des § 11 Abs 1 Z 1 benützt (Wertung). -/
  nichtBenuetzt : Wertung
  /-- Z 3: Der auf die Wohnung entfallende Anteil des Förderungsdarlehens ist gekündigt oder zurückgezahlt **und** ein
      allenfalls gewährter Baukostenzuschuss zurückbezahlt (Tatsache; beide Teile müssen zutreffen). -/
  foerderungsdarlehenUndBaukostenzuschuss : Bool
  /-- Z 4: Ein Kündigungsgrund nach § 13 Abs 2 Z 1 und 3 liegt vor (Wertung). -/
  kuendigungsgrund : Wertung
  /-- Z 5: Der Aufforderung zum Nachweis der Förderungswürdigkeit bei der Überprüfung nach fünf und 15 Jahren wurde nicht
      entsprochen (Tatsache). -/
  nachweisNichtErbracht : Bool
  /-- Z 6: Über das Vermögen ist ein Verfahren nach der Insolvenzordnung eröffnet worden (Tatsache). -/
  insolvenzEroeffnet : Bool
  deriving DecidableEq, Repr

open AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- § 19 Abs 1 WWFSG: Wird das Eigenmittelersatzdarlehen sofort zur Gänze fällig? Eine Kleene-Oder-Verknüpfung der sechs Gründe
    („oder“ nach Z 5): Ein feststehender Grund macht es fällig, auch wenn Wertungen offen sind; sind alle Gründe verneint,
    ist es nicht fällig; sonst offen. Z 2 hat zwei Alternativen. -/
def faelligkeit (l : Lage) : Wertung :=
  oder l.zuUnrecht (oder (oder (ofBool l.keinRechtMehr) l.nichtBenuetzt)
    (oder (ofBool l.foerderungsdarlehenUndBaukostenzuschuss)
      (oder l.kuendigungsgrund (oder (ofBool l.nachweisNichtErbracht) (ofBool l.insolvenzEroeffnet)))))

/-- Eine Lage ohne jeden Grund, alle Wertungen verneint. -/
def keinGrund : Lage :=
  { zuUnrecht := .nein, keinRechtMehr := false, nichtBenuetzt := .nein, foerderungsdarlehenUndBaukostenzuschuss := false,
    kuendigungsgrund := .nein, nachweisNichtErbracht := false, insolvenzEroeffnet := false }

/-- **Satz (Ausgänge):** Ohne Grund ist das Darlehen nicht fällig; mit einem Grund der Tatsachen fällig; mit nur einer offenen
    Wertung offen; ein feststehender Grund geht einer offenen Wertung vor. -/
theorem faelligkeit_ausgaenge :
    faelligkeit keinGrund = .nein ∧ faelligkeit { keinGrund with nachweisNichtErbracht := true } = .ja ∧
    faelligkeit { keinGrund with kuendigungsgrund := .offen } = .offen ∧
    faelligkeit { keinGrund with kuendigungsgrund := .offen, insolvenzEroeffnet := true } = .ja := by decide

/-- **Satz (Insolvenz macht fällig):** Ein eröffnetes Insolvenzverfahren macht das Darlehen sofort fällig (Z 6), gleich, wie die
    Wertungen ausfallen. -/
theorem insolvenz_macht_faellig (l : Lage) (h : l.insolvenzEroeffnet = true) : faelligkeit l = .ja := by
  unfold faelligkeit
  rw [h]
  cases l.zuUnrecht <;> cases l.nichtBenuetzt <;> cases l.kuendigungsgrund <;> cases l.keinRechtMehr <;>
    cases l.foerderungsdarlehenUndBaukostenzuschuss <;> cases l.nachweisNichtErbracht <;> rfl

/-- **Satz (feststehend schlägt offen):** Ist einer der Gründe der Tatsachen (Z 2 erste Alternative, Z 3, Z 5, Z 6) gegeben, ist
    das Darlehen fällig, auch wenn alle drei Wertungen (Z 1, Z 2 zweite Alternative, Z 4) offen sind. -/
theorem faelligkeit_feststehend_schlaegt_offen (l : Lage) (h1 : l.zuUnrecht = .offen) (h2 : l.nichtBenuetzt = .offen)
    (h3 : l.kuendigungsgrund = .offen)
    (h : l.keinRechtMehr = true ∨ l.foerderungsdarlehenUndBaukostenzuschuss = true ∨ l.nachweisNichtErbracht = true ∨
      l.insolvenzEroeffnet = true) :
    faelligkeit l = .ja := by
  unfold faelligkeit
  rw [h1, h2, h3]
  rcases h with h | h | h | h <;> rw [h] <;>
    cases l.keinRechtMehr <;> cases l.foerderungsdarlehenUndBaukostenzuschuss <;> cases l.nachweisNichtErbracht <;>
    cases l.insolvenzEroeffnet <;> first | rfl | simp_all

/-- **Satz (Monotonie):** Entscheidet man die Wertungen (`zuUnrecht`, `nichtBenuetzt`, `kuendigungsgrund`), ändert das ein
    entschiedenes Ergebnis nicht. -/
theorem faelligkeit_mono (l l' : Lage) (hr : l.keinRechtMehr = l'.keinRechtMehr)
    (hb : l.foerderungsdarlehenUndBaukostenzuschuss = l'.foerderungsdarlehenUndBaukostenzuschuss)
    (hn : l.nachweisNichtErbracht = l'.nachweisNichtErbracht) (hi : l.insolvenzEroeffnet = l'.insolvenzEroeffnet)
    (h1 : Wertung.Verfeinert l.zuUnrecht l'.zuUnrecht) (h2 : Wertung.Verfeinert l.nichtBenuetzt l'.nichtBenuetzt)
    (h3 : Wertung.Verfeinert l.kuendigungsgrund l'.kuendigungsgrund) :
    Wertung.Verfeinert (faelligkeit l) (faelligkeit l') := by
  unfold faelligkeit
  open AustrianLawLean.Grundlagen.Wertung.Wertung in
  rw [← hr, ← hb, ← hn, ← hi]
  open AustrianLawLean.Grundlagen.Wertung.Wertung in
  exact oder_mono h1 (oder_mono (oder_mono (verfeinert_refl _) h2)
    (oder_mono (verfeinert_refl _) (oder_mono h3 (oder_mono (verfeinert_refl _) (verfeinert_refl _)))))

/-- § 19 Abs 3 WWFSG: Zinsen in Höhe von 4 vH pro Jahr auf das aushaftende Darlehen (in Cent), als Jahresbetrag, abgerundet auf
    einen Cent (Lesart (5)). -/
def jahreszinsen (aushaftend : Nat) : Nat := aushaftend * 4 / 100

/-- **Satz (Zinsen, Beispiel):** Auf ein aushaftendes Darlehen von 4 000 Euro sind es 160 Euro im Jahr; bei 1,01 Euro vier Cent (4,04 abgerundet). -/
theorem jahreszinsen_beispiel : jahreszinsen 400000 = 16000 ∧ jahreszinsen 101 = 4 := by decide

end AustrianLawLean.WWFSG.Eigenmittelersatz
