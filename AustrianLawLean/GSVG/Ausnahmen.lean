import AustrianLawLean.GSVG.Pflicht
import AustrianLawLean.UStG.Kleinunternehmer
import AustrianLawLean.Grundlagen.Wertung

/-!
# GSVG: Ausnahmen von der Pflichtversicherung (§§ 4, 5), Verordnungen für die freien Berufe

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 4 (`NOR40210875`), § 5
(`NOR40210876`).

Gelesene Verordnungen nach § 5 (eigene Kundmachungen): BGBl. II Nr. 471/2005, § 1 (`NOR40073235`, Krankenversicherung der
Kammern der freien Berufe), BGBl. II Nr. 522/2004, § 1 (`NOR40061015`, Pensionsversicherung der Rechtsanwälte), BGBl. II
Nr. 534/2004, § 1 (`NOR40061136`, Pensionsversicherung der Ziviltechniker). UStG § 6 Abs 1 Z 27: siehe
`UStG.Kleinunternehmer`. BGBl. I Nr. 147/2026 ändert §§ 4 und 5 nicht; er ergänzt § 76 Abs 1 (ab 1. Jänner 2027):
*Leistungen nach § 102c können unabhängig von der Wirksamkeit der Anzeige für das Ende der Kranken- und Pensionsversicherung
zurückgefordert werden, wenn für Zeiträume nach § 102c Abs. 1 rückwirkend ein Ruhen nach § 4 Abs. 1 Z 1 angezeigt wird.*

Zitate:
* **§ 4 Abs 1 Z 1 GSVG:** „längstens jedoch bis zu 18 Monaten vor der Anzeige, zurück, wenn der Versicherte in dieser Zeit keine
  Leistungen aus dem jeweiligen Zweig der Pflichtversicherung in Anspruch genommen hat“.
* **§ 4 Abs 1 Z 5 GSVG:** „das Zwölffache des Betrages nach § 25 Abs. 4 nicht übersteigen; dies gilt nicht für Personen, die
  eine Erklärung nach § 2 Abs. 1 Z 4 zweiter Satz abgegeben haben“.
* **§ 4 Abs 1 Z 7 GSVG:** „daß ihre Umsätze aus sämtlichen unternehmerischen Tätigkeiten die Umsatzgrenze des § 6 Abs. 1 Z 27
  des Umsatzsteuergesetzes 1994, BGBl. Nr. 663, und ihre Einkünfte aus dieser Tätigkeit jährlich das Zwölffache des Betrages
  nach § 25 Abs. 4 nicht übersteigen.“
* **§ 4 Abs 1 Z 7 lit a GSVG:** „die innerhalb der letzten 60 Kalendermonate nicht mehr als zwölf Kalendermonate nach diesem
  Bundesgesetz pflichtversichert war oder“.
* **§ 4 Abs 1 Z 8 GSVG:** „sechs Monate abgelaufen sind“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "GSVG §4" --gericht Vwgh` (94 Treffer, die ersten zehn im Text) und `"GSVG §5"` (40 Treffer, die
ersten zehn im Text).
* VwGH 2. 4. 2026, Ra 2023/08/0086 (ECLI:AT:VWGH:2026:RA2023080086.L03): Für § 4 Abs 1 Z 7 seien die summierten Umsätze und
  Einkünfte aus sämtlichen selbständigen Erwerbstätigkeiten heranzuziehen.
* VwGH 2. 7. 2024, Ro 2023/08/0006 (ECLI:AT:VWGH:2024:RO2023080006.J04): Bei der Versicherungsgrenze nach § 4 Abs 1 Z 5 seien
  die Einkünfte aus Kapitalvermögen eines Gesellschafter-Geschäftsführers mitzurechnen.
* VwGH 2. 6. 2022, Ra 2022/08/0069 (ECLI:AT:VWGH:2022:RA2022080069.L01): Die §§ 4 und 5 regelten die Ausnahmen abschließend.
* VwGH 3. 9. 2026, Ra 2025/08/0025 (ECLI:AT:VWGH:2026:RA2025080025.L13): § 5 Abs 1 gelte nur für Tätigkeiten nach § 2 Abs 1
  Z 4; bei § 2 Abs 1 Z 1 bis 3 trete die Ausnahme nicht ein.

## Spannungen

### § 5 nur für Neue Selbständige
**Art:** Einschränkung.
**Wortlaut:** § 5 Abs 1 nimmt Personen auf Grund der Kammerzugehörigkeit und „auf Grund der Ausübung einer selbständigen
Erwerbstätigkeit im Sinne des § 2 Abs. 1 Z 4“ aus, „von der Pflichtversicherung“ ohne Nennung der Tatbestände.
**Rechtsprechung:** Ra 2025/08/0025 (ECLI:AT:VWGH:2026:RA2025080025.L13): keine Ausnahme bei § 2 Abs 1 Z 1 bis 3.
**Modell:** `kvVerordnet` und `pvVerordnet` verlangen eine Tätigkeit nach Z 4; eine Tätigkeit nach Z 1 bis 3 wird nicht
ausgenommen.

**Lesart zur Umsatzgrenze des § 4 Abs 1 Z 7:** Der Verweis auf „die Umsatzgrenze“ des § 6 Abs 1 Z 27 UStG kann die 55 000 Euro
ohne die 10-Prozent-Toleranz meinen oder auch die Toleranz einschließen. `umsatzOk` sagt bis 55 000 Euro ja, über 60 500 Euro
nein, dazwischen offen. Ob Umsätze netto oder brutto zählen, folgt aus der UStG-Berechnung (Eingabe `umsatz`, anrechenbarer
Umsatz).
**Lesart zur „innerhalb der letzten fünf Kalenderjahre“ erfüllten Voraussetzung (lit c):** Der Text sagt nicht, ob alle fünf
Jahre oder eines genügen; `berechtigt` antwortet bei fünf Jahren ja, bei keinem nein, sonst offen.

## Befunde

* **Die Versicherungsgrenze gilt nicht für Erklärte (`z5_erklaerung`):** Ohne Erklärung sind Neue Selbständige bis einschließlich
  6 613,20 Euro im Jahr ausgenommen, mit Erklärung nicht.
* **Kleinunternehmer brauchen zwei Grenzen und eine Vorbedingung (`klein_beispiele`):** Umsätze höchstens 55 000 Euro, Einkünfte
  höchstens 6 613,20 Euro im Jahr, außerdem höchstens zwölf Pflichtversicherungsmonate in 60 Monaten, Regelpensionsalter oder
  57 Jahre samt früherer Erfüllung der Grenzen.
* **Ein Ruhen wirkt höchstens 18 Monate zurück, ohne Leistungsbezug (`ruhen_18_monate`).**
* **Unbekannter Aufenthalt wirkt erst nach sechs Monaten (`aufenthalt_sechs_monate`).**

## Annahmen

(1) Die Ausnahmen sind für die am 31. Dezember 2026 geltende Fassung gerechnet. (2) Die Grenze nach § 4 Abs 1 Z 7 wird für das
Kalenderjahr des Antrags gerechnet; bei Kinderbetreuungsgeld für die Zahl der Monate. (3) `pflichtNachP2` gilt nur für die
Pflichtversicherung nach § 2; Teilversicherungen (§ 3) und § 14b stehen in eigenen Funktionen.

## Mutationstest

`tools/mutiere.py`: 186 Mutanten, 182 gültig. Acht Überlebende des ersten Laufs: sechs (Monatsgrenze bei
Kinderbetreuungsgeld, Monatszahl beim Wegfall, Grenztage der Mutterschaftsunterbrechung) sind seither durch Beispiele
gebunden. Die zwei Vergleiche in `ruhenWirktAb` sind gleichwertig: bei gleichen Daten liefern beide Zweige denselben Tag.

## Nicht modelliert

* Die Glaubhaftmachung selbst, das Verfahren und die Entscheidung der SVS; die Bescheidpraxis.
* Unionsrecht (VO (EG) 883/2004 Art 11 bis 13): nicht gelesen.
* Sonstige Ausnahmen außerhalb der §§ 4 und 5 (etwa im FSVG); § 4 Abs 3 Z 2 nennt für die Pensionsversicherung weitere, die hier
  als Eingaben stehen.

@nicht-modelliert p4/abs3/satz1: Anmerkung der Redaktion zu einer Novelle (Wortlaut des ersetzten Ausdrucks), keine Regel
@nicht-modelliert p4/abs3/satz2: Anmerkung der Redaktion zum richtigen Wortlaut der Novelle, keine Regel
@nicht-modelliert p4/abs3/z2/satz2: nur die Ziffer einer redaktionellen Anmerkung, die Regel steht in Satz 1
@nicht-modelliert p5/abs1/s1/satz2: Voraussetzung der Verordnungserlassung für die Pensionsversicherung; die erlassenen Verordnungen werden gerechnet
@nicht-modelliert p5/abs1/s1/satz3: Zuständigkeit zur Feststellung der Gleichwertigkeit, keine Rechtsfolge für die Versicherten
@nicht-modelliert p5/abs2/satz1: abgelaufene Antragsfrist der Kammern (1. Oktober 1999), ihr Ergebnis sind die Verordnungen
@nicht-modelliert p5/abs2/satz2: Ermächtigung zur Rückwirkung; die Verordnungen nennen ihr Inkrafttreten selbst
@nicht-modelliert p5/abs3: Vermutung der Gleichwertigkeit bei der Verordnungserlassung, keine eigene Ausnahme
@nicht-modelliert p5/abs4/satz1: Auskunftsweg zwischen Sozialversicherungsträgern und Kammern, keine Rechtsfolge für die Versicherten
@nicht-modelliert p5/abs4/satz2: Kostentragung der ersuchenden Stelle, betrifft Kammern und Dachverband

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5 GSVG, BGBl. II Nr. 471/2005, 522/2004, 534/2004, § 6 Abs 1 Z 27 UStG, VwGH Ra 2023/08/0086, Ra 2025/08/0025 | `z5_erklaerung`, `klein_beispiele`, `ruhen_18_monate`, `aufenthalt_sechs_monate`, `z5_wie_beitragsgrundlage`, `verordnungen_stichtage`

namespace AustrianLawLean.GSVG.Ausnahmen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 4 Abs 1 -/

/-- § 4 Abs 1 Z 1: Erster Tag, für den die Ausnahme wegen Ruhens wirkt (je Versicherungszweig). Ohne Leistungsbezug aus dem
    Zweig wirkt sie bis zu 18 Monate vor der Anzeige zurück, nie vor den Beginn des Ruhens; mit Leistungsbezug in dieser
    Zeit ist die Rückwirkung ausgeschlossen (Lesart: die Ausnahme beginnt dann mit der Anzeige).
    @key p4/abs1/satz1, p4/abs1/z1 -/
def ruhenWirktAb (beginnRuhen anzeige : Datum) (leistungImZeitraum : Bool) : Datum :=
  if leistungImZeitraum then anzeige
  else
    let grenze := Datum.plusMonate ⟨anzeige.jahr - 2, anzeige.monat, anzeige.tag⟩ 6
    if Datum.lt beginnRuhen grenze then grenze
    else if Datum.lt anzeige beginnRuhen then anzeige else beginnRuhen

/-- § 4 Abs 1 Z 2: Angehörige der Orden und Kongregationen der katholischen Kirche und der Anstalten der Evangelischen Diakonie.
    @key p4/abs1/z2 -/
def ordensangehoerige (katholischerOrden evangelischeDiakonie : Bool) : Bool := katholischerOrden || evangelischeDiakonie

/-- § 4 Abs 1 Z 3: Verpächter für die Dauer der Verpachtung, wenn die Kammermitgliedschaft nur auf der verpachteten
    Berechtigung beruht.
    @key p4/abs1/z3 -/
def verpaechter (verpachtet nurDadurchKammermitglied : Bool) : Bool := verpachtet && nurDadurchKammermitglied

/-- § 4 Abs 1 Z 4: bedingte Zurücklegung der Berechtigung.
    @key p4/abs1/z4 -/
def bedingteZuruecklegung (bedingtZurueckgelegt keineTaetigkeitMehr fortsetzungGestattet : Bool) : Bool :=
  bedingtZurueckgelegt && keineTaetigkeitMehr && fortsetzungGestattet

/-- § 4 Abs 1 Z 5: Neue Selbständige unter der Versicherungsgrenze (Einkünfte höchstens das Zwölffache der
    Mindestbeitragsgrundlage, `mind` in Cent) ohne Erklärung.
    @key p4/abs1/z5 -/
def z5 (mind : Nat) (einkuenfteJahr : Int) (erklaert : Bool) : Bool :=
  !erklaert && decide (einkuenfteJahr ≤ (Beitragsgrundlage.jahresgrenze mind : Int))

/-- Sachverhalt zur Kleinunternehmer-Ausnahme (§ 4 Abs 1 Z 7). -/
structure Klein where
  /-- Person nach § 2 Abs 1 Z 1 GSVG oder § 2 Abs 2 FSVG. -/
  personenkreis : Bool
  /-- Antrag gestellt. -/
  antrag : Bool
  /-- Anrechenbarer Umsatz aus sämtlichen unternehmerischen Tätigkeiten (Cent). -/
  umsatz : Nat
  /-- Einkünfte aus diesen Tätigkeiten (Cent), Verluste negativ. -/
  einkuenfte : Int
  /-- Pflichtversicherungsmonate nach dem GSVG in den letzten 60 Kalendermonaten. -/
  pflichtmonate60 : Nat
  /-- Regelpensionsalter (§ 130 Abs 1) erreicht. -/
  regelpensionsalter : Bool
  /-- Vollendete Lebensjahre. -/
  alter : Nat
  /-- In wie vielen der letzten fünf Kalenderjahre vor der Antragstellung die Grenzen erfüllt waren. -/
  jahreMitVoraussetzungen : Nat
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Z 7: Umsatzgrenze für `monate` Kalendermonate (12 für das ganze Jahr). Bis zur Grenze ja, über der Grenze mit
    10 Prozent nein, dazwischen offen (Lesart zur Toleranz). -/
def umsatzOk (umsatz monate : Nat) : Wertung :=
  if 12 * umsatz ≤ monate * UStG.Kleinunternehmer.grenzeCent then .ja
  else if 120 * umsatz > 11 * monate * UStG.Kleinunternehmer.grenzeCent then .nein
  else .offen

/-- § 4 Abs 1 Z 7: Einkünftegrenze für `monate` Kalendermonate: das Zwölffache der Mindestbeitragsgrundlage, anteilig. -/
def einkuenfteOk (mind : Nat) (einkuenfte : Int) (monate : Nat) : Bool := decide (einkuenfte ≤ (monate * mind : Nat))

/-- § 4 Abs 1 Z 7 Satz 3 mit lit a bis c: Wer darf den Antrag stellen?
    @key p4/abs1/z7/satz3, p4/abs1/z7/lita, p4/abs1/z7/litb, p4/abs1/z7/litc -/
def berechtigt (k : Klein) : Wertung :=
  if k.pflichtmonate60 ≤ 12 ∨ k.regelpensionsalter = true then .ja
  else if k.alter < 57 then .nein
  else if 5 ≤ k.jahreMitVoraussetzungen then .ja
  else if k.jahreMitVoraussetzungen = 0 then .nein
  else .offen

/-- § 4 Abs 1 Z 7 Satz 1 und 3: Ausnahme für das ganze Kalenderjahr. Die Voraussetzungen sind glaubhaft zu machen.
    @key p4/abs1/z7/satz1 -/
def kleinunternehmer (mind : Nat) (k : Klein) : Wertung :=
  (Wertung.ofBool (k.personenkreis && k.antrag && einkuenfteOk mind k.einkuenfte 12)).und
    ((umsatzOk k.umsatz 12).und (berechtigt k))

/-- § 4 Abs 1 Z 7 Schlussteil Satz 3: Während Kinderbetreuungsgeld oder Kindererziehung ist der Antrag ohne lit a bis c
    möglich; die Grenzen sind für die `monate` Monate herabgesetzt (nur Monate mit mindestens einem Tag Bezug oder
    Erziehungszeit).
    @key p4/abs1/z7/s1/satz3 -/
def kleinunternehmerKindzeit (mind : Nat) (personenkreis antrag : Bool) (umsatz : Nat) (einkuenfte : Int) (monate : Nat) :
    Wertung :=
  (Wertung.ofBool (personenkreis && antrag && decide (1 ≤ monate) && einkuenfteOk mind einkuenfte monate)).und
    (umsatzOk umsatz monate)

/-- § 4 Abs 1 Z 7 Satz 2: Trifft die Glaubhaftmachung nach Ablauf des Jahres nicht zu, ist der Wegfall im Nachhinein
    festzustellen (`ja`: festzustellen).
    @key p4/abs1/z7/satz2 -/
def wegfallImNachhinein (mind : Nat) (umsatz : Nat) (einkuenfte : Int) : Wertung :=
  ((umsatzOk umsatz 12).und (Wertung.ofBool (einkuenfteOk mind einkuenfte 12))).nicht

/-- § 4 Abs 1 Z 7 Schlussteil Satz 1 und 2: Frühester Beginn der Ausnahme. Mit Beginn des Kalenderjahres des Antrags; bei
    rückwirkender Geltendmachung und Leistungsbezug im Jahr erst mit dem Ersten des Monats nach der Antragstellung.
    @key p4/abs1/z7/s1/satz1, p4/abs1/z7/s1/satz2 -/
def beginnKleinunternehmer (antrag : Datum) (leistungenImJahr : Bool) : Datum :=
  if leistungenImJahr then
    (if antrag.monat = 12 then ⟨antrag.jahr + 1, 1, 1⟩ else ⟨antrag.jahr, antrag.monat + 1, 1⟩)
  else ⟨antrag.jahr, 1, 1⟩

/-- § 4 Abs 1 Z 8: Ohne Abgabestelle und Zustellbevollmächtigten, sobald sechs Monate seit der Kenntnis des
    Versicherungsträgers von der Aufgabe der Abgabestelle abgelaufen sind. `z4NichtFestgestellt` betrifft die nach § 2
    Abs 1 Z 4 noch nicht festgestellte Pflichtversicherung: Für sie greift Z 8 nicht.
    @key p4/abs1/z8 -/
def unbekannterAufenthalt (abgabestelle zustellbevollmaechtigt z4NichtFestgestellt : Bool) (kenntnis tag : Datum) : Bool :=
  !abgabestelle && !zustellbevollmaechtigt && !z4NichtFestgestellt && Datum.lt (kenntnis.plusMonate 6) tag

/-- § 4 Abs 1 Z 9: Künstler, die das Ruhen der selbständigen künstlerischen Tätigkeit nach § 22a K-SVFG gemeldet haben, für die
    Dauer der Wirksamkeit.
    @key p4/abs1/z9 -/
def kuenstlerRuhen (ruhenGemeldet wirksam : Bool) : Bool := ruhenGemeldet && wirksam

/-- § 4 Abs 1 Z 10: Unterbrechung einer Tätigkeit nach § 2 Abs 1 Z 4 im Zeitraum nach § 102a Abs 1 (Wochengeld),
    ab der Anzeige, frühestens ab Beginn, spätestens bis Ende dieses Zeitraums.
    @key p4/abs1/z10 -/
def unterbrechungMutterschaft (nachZ4 : Bool) (zeitraumBeginn zeitraumEnde anzeige tag : Datum)
    (wiederaufgenommen : Bool) : Bool :=
  nachZ4 && !wiederaufgenommen && Datum.le zeitraumBeginn tag && Datum.le anzeige tag && Datum.le tag zeitraumEnde

/-- § 4 Abs 1 Z 11: Unterbrechung nach § 2 Abs 1 Z 4 für die Familienzeit nach § 3 Abs 2 FamZeitbG, ab der Anzeige bis zur
    Wiederaufnahme.
    @key p4/abs1/z11 -/
def unterbrechungFamilienzeit (nachZ4 : Bool) (anzeige tag : Datum) (wiederaufgenommen : Bool) : Bool :=
  nachZ4 && !wiederaufgenommen && Datum.le anzeige tag

/-! ## § 4 Abs 2 und 3 -/

/-- § 4 Abs 2: Bezieher einer GSVG-Pension sind von der Krankenversicherung ausgenommen, wenn der Bezug im Wesentlichen auf eine
    nicht krankenversicherungspflichtige Tätigkeit zurückgeht (lit a, Wertung) oder solange für die Gruppe nach einem Antrag
    nach § 5 keine Krankenversicherung besteht (lit b).
    @key p4/abs2/satz1, p4/abs2/z2/satz1, p4/abs2/z2/lita, p4/abs2/z2/litb -/
def pensionKvAusnahme (beziehtGsvgPension : Bool) (imWesentlichenOhneKv : Wertung) (gruppeNachP5Ausgenommen : Bool) : Wertung :=
  (Wertung.ofBool beziehtGsvgPension).und (imWesentlichenOhneKv.oder (.ofBool gruppeNachP5Ausgenommen))

/-- § 4 Abs 3 Z 2: Ausnahme von der Pensionsversicherung bei ASVG-Pensionsversicherung aus derselben Tätigkeit, daraus
    folgenden Leistungsansprüchen oder bei Notarversicherung bzw. Vorsorge nach dem Notarversorgungsgesetz.
    @key p4/abs3/z2/satz1 -/
def pvAusnahmeAsvg (asvgAusDieserTaetigkeit leistungsanspruch notarVersorgung : Bool) : Bool :=
  asvgAusDieserTaetigkeit || leistungsanspruch || notarVersorgung

/-- § 4 Abs 3 Z 4: Wer bei Antritt des Dienstes nach Z 2 ausgenommen war, bleibt für dessen Dauer ausgenommen.
    @key p4/abs3/z4 -/
def pvAusnahmeDienst (beiAntrittNachZ2Ausgenommen imDienst : Bool) : Bool := beiAntrittNachZ2Ausgenommen && imDienst

/-! ## § 5 und die Verordnungen -/

/-- Die Kammern der freien Berufe, für die Verordnungen nach § 5 bestehen. -/
inductive Kammer where
  | aerzte
  | rechtsanwaelte
  | apotheker
  | ziviltechniker
  | patentanwaelte
  | wirtschaftstreuhaender
  | tieraerzte
  | notare
  /-- Eine andere Kammer: Keine der drei gelesenen Verordnungen nennt sie. -/
  | andere
  deriving DecidableEq, Repr

/-- BGBl. II Nr. 471/2005 (rückwirkend ab 1. Jänner 2000): Ausnahme von der Krankenversicherung für eine Tätigkeit nach § 2
    Abs 1 Z 4, die die Zugehörigkeit zu einer dieser Kammern begründet. Ohne Tätigkeit nach Z 4: nein (VwGH Ra 2025/08/0025);
    vor 2000 oder für andere Kammern offen.
    @key p5/abs1/satz1, p5/abs1/z1, p5/abs1/z2, p5/abs1/s1/satz1 -/
def kvVerordnet (k : Kammer) (taetigkeitNachZ4 : Bool) (tag : Datum) : Wertung :=
  if !taetigkeitNachZ4 then .nein
  else if Datum.lt tag ⟨2000, 1, 1⟩ then .offen
  else match k with
    | .andere => .offen
    | _ => .ja

/-- BGBl. II Nr. 522/2004 (Rechtsanwälte, ab 2000) und Nr. 534/2004 (Ziviltechniker, ab 2005): Ausnahme von der
    Pensionsversicherung. Für andere Kammern und frühere Tage offen (diese Verordnungen nennen sie nicht).
    @key p5/abs1/satz1 -/
def pvVerordnet (k : Kammer) (taetigkeitNachZ4 : Bool) (tag : Datum) : Wertung :=
  if !taetigkeitNachZ4 then .nein
  else match k with
    | .rechtsanwaelte => if Datum.lt tag ⟨2000, 1, 1⟩ then .offen else .ja
    | .ziviltechniker => if Datum.lt tag ⟨2005, 1, 1⟩ then .offen else .ja
    | _ => .offen

/-! ## Zusammenführung für § 2 -/

/-- Pflichtversicherung nach § 2 in einem Zweig: Ein Tatbestand des § 2 Abs 1 und keine Ausnahme. Ohne Tatbestand folgt aus
    § 2 keine Pflichtversicherung (§ 3 und § 14b sind eigene Wege); greift eine Ausnahme, ist sie ausgeschlossen; ist eine
    Ausnahme offen, ist das Ergebnis offen. `altbestand`: Fortdauer der Krankenversicherung aus den Übergangsartikeln
    (`GSVG.UebergangArtikel`, `altbestandKv`); sie bleibt trotz Ausnahme bestehen. Für die Pensionsversicherung ist sie nein. -/
def pflichtNachP2 (tatbestandErfuellt : Bool) (ausnahmen : List Wertung) (altbestand : Wertung) : Wertung :=
  altbestand.oder ((Wertung.ofBool tatbestandErfuellt).und (ausnahmen.foldl Wertung.oder .nein).nicht)

/-! ## Sätze -/

/-- Befund: Die Versicherungsgrenze liegt bei 6 613,20 Euro (2026 und 2027): genau so viel ohne Erklärung ist ausgenommen, ein
    Cent mehr nicht, mit Erklärung nie. -/
theorem z5_erklaerung :
    z5 Beitragsgrundlage.mindest2026 661320 false = true ∧ z5 Beitragsgrundlage.mindest2026 661321 false = false ∧
    z5 Beitragsgrundlage.mindest2026 100 true = false ∧ z5 Beitragsgrundlage.mindest2027 661320 false = true := by
  decide

/-- Befund: § 4 Abs 1 Z 5 rechnet genau wie die ältere Funktion zur Pflichtversicherung in `GSVG.Beitragsgrundlage`. -/
theorem z5_wie_beitragsgrundlage (mind : Nat) (e : Int) (erklaert : Bool) :
    Beitragsgrundlage.pflichtversichert .neuSelbstaendig mind e erklaert = !z5 mind e erklaert := by
  have h : decide ((Beitragsgrundlage.jahresgrenze mind : Int) < e) =
      !decide (e ≤ (Beitragsgrundlage.jahresgrenze mind : Int)) := by
    by_cases hc : e ≤ (Beitragsgrundlage.jahresgrenze mind : Int)
    · have : ¬ ((Beitragsgrundlage.jahresgrenze mind : Int) < e) := by omega
      simp [hc, this]
    · have : (Beitragsgrundlage.jahresgrenze mind : Int) < e := by omega
      simp [hc, this]
  simp only [Beitragsgrundlage.pflichtversichert, z5, h]
  cases erklaert <;> simp

/-- Befund: Kleinunternehmer 2026: an den Grenzen (55 000 Euro Umsatz, 6 613,20 Euro Einkünfte) ja, mit einem Cent mehr
    Einkünften nein, über der Grenze bis 60 500 Euro offen, darüber nein; ohne Antrag nein; mit 13 Pflichtmonaten erst ab 57
    oder Regelpensionsalter. -/
theorem klein_beispiele :
    kleinunternehmer 55110 ⟨true, true, 5500000, 661320, 0, false, 30, 0⟩ = .ja ∧
    kleinunternehmer 55110 ⟨true, true, 5500000, 661321, 0, false, 30, 0⟩ = .nein ∧
    kleinunternehmer 55110 ⟨true, true, 5500001, 0, 0, false, 30, 0⟩ = .offen ∧
    kleinunternehmer 55110 ⟨true, true, 6050000, 0, 0, false, 30, 0⟩ = .offen ∧
    kleinunternehmer 55110 ⟨true, true, 6050001, 0, 0, false, 30, 0⟩ = .nein ∧
    kleinunternehmer 55110 ⟨true, false, 0, 0, 0, false, 30, 0⟩ = .nein ∧
    kleinunternehmer 55110 ⟨false, true, 0, 0, 0, false, 30, 0⟩ = .nein ∧
    kleinunternehmer 55110 ⟨true, true, 0, 0, 12, false, 30, 0⟩ = .ja ∧
    kleinunternehmer 55110 ⟨true, true, 0, 0, 13, false, 56, 5⟩ = .nein ∧
    kleinunternehmer 55110 ⟨true, true, 0, 0, 13, false, 57, 5⟩ = .ja ∧
    kleinunternehmer 55110 ⟨true, true, 0, 0, 13, false, 57, 4⟩ = .offen ∧
    kleinunternehmer 55110 ⟨true, true, 0, 0, 13, false, 57, 0⟩ = .nein ∧
    kleinunternehmer 55110 ⟨true, true, 0, 0, 100, true, 66, 0⟩ = .ja := by decide

/-- Befund: Ein Ruhen wirkt ohne Leistungsbezug bis 18 Monate zurück, nicht vor den Beginn des Ruhens; mit Leistungsbezug
    gar nicht. -/
theorem ruhen_18_monate :
    ruhenWirktAb ⟨2020, 1, 1⟩ ⟨2026, 9, 15⟩ false = ⟨2025, 3, 15⟩ ∧
    ruhenWirktAb ⟨2025, 3, 16⟩ ⟨2026, 9, 15⟩ false = ⟨2025, 3, 16⟩ ∧
    ruhenWirktAb ⟨2025, 3, 14⟩ ⟨2026, 9, 15⟩ false = ⟨2025, 3, 15⟩ ∧
    ruhenWirktAb ⟨2020, 1, 1⟩ ⟨2026, 9, 15⟩ true = ⟨2026, 9, 15⟩ ∧
    ruhenWirktAb ⟨2026, 10, 1⟩ ⟨2026, 9, 15⟩ false = ⟨2026, 9, 15⟩ := by decide +kernel

/-- Befund: Die Ausnahme beginnt erst, wenn die sechs Monate abgelaufen sind; am letzten Tag der sechs Monate noch nicht. -/
theorem aufenthalt_sechs_monate :
    unbekannterAufenthalt false false false ⟨2026, 1, 10⟩ ⟨2026, 7, 10⟩ = false ∧
    unbekannterAufenthalt false false false ⟨2026, 1, 10⟩ ⟨2026, 7, 11⟩ = true ∧
    unbekannterAufenthalt true false false ⟨2026, 1, 10⟩ ⟨2027, 1, 1⟩ = false ∧
    unbekannterAufenthalt false true false ⟨2026, 1, 10⟩ ⟨2027, 1, 1⟩ = false ∧
    unbekannterAufenthalt false false true ⟨2026, 1, 10⟩ ⟨2027, 1, 1⟩ = false := by decide +kernel

/-- Befund: Die Verordnungen gelten ab dem 1. Jänner 2000 (Ziviltechniker: 2005); davor und für andere Kammern offen; ohne
    Tätigkeit nach Z 4 keine Ausnahme. -/
theorem verordnungen_stichtage :
    kvVerordnet .aerzte true ⟨2000, 1, 1⟩ = .ja ∧ kvVerordnet .aerzte true ⟨1999, 12, 31⟩ = .offen ∧
    kvVerordnet .notare true ⟨2026, 1, 1⟩ = .ja ∧ kvVerordnet .andere true ⟨2026, 1, 1⟩ = .offen ∧
    kvVerordnet .rechtsanwaelte false ⟨2026, 1, 1⟩ = .nein ∧
    pvVerordnet .rechtsanwaelte true ⟨2000, 1, 1⟩ = .ja ∧ pvVerordnet .rechtsanwaelte true ⟨1999, 12, 31⟩ = .offen ∧
    pvVerordnet .ziviltechniker true ⟨2005, 1, 1⟩ = .ja ∧ pvVerordnet .ziviltechniker true ⟨2004, 12, 31⟩ = .offen ∧
    pvVerordnet .aerzte true ⟨2026, 1, 1⟩ = .offen ∧ pvVerordnet .rechtsanwaelte false ⟨2026, 1, 1⟩ = .nein := by decide

/-- Befund: Eine greifende Ausnahme schließt aus, eine offene lässt offen, ohne Tatbestand folgt aus § 2 nichts. -/
theorem pflicht_dreiwertig :
    pflichtNachP2 true [] .nein = .ja ∧ pflichtNachP2 true [.nein, .ja] .nein = .nein ∧
    pflichtNachP2 true [.nein, .offen] .nein = .offen ∧ pflichtNachP2 false [] .nein = .nein ∧
    pflichtNachP2 true [.ja] .ja = .ja ∧ pflichtNachP2 false [] .offen = .offen := by decide

example : ordensangehoerige true false = true ∧ ordensangehoerige false true = true ∧
    ordensangehoerige false false = false := by decide

example : verpaechter true true = true ∧ verpaechter true false = false ∧ verpaechter false true = false := by decide

example : bedingteZuruecklegung true true true = true ∧ bedingteZuruecklegung true true false = false ∧
    bedingteZuruecklegung true false true = false := by decide

example : beginnKleinunternehmer ⟨2026, 5, 3⟩ false = ⟨2026, 1, 1⟩ ∧ beginnKleinunternehmer ⟨2026, 5, 3⟩ true = ⟨2026, 6, 1⟩ ∧
    beginnKleinunternehmer ⟨2026, 12, 3⟩ true = ⟨2027, 1, 1⟩ := by decide

example : wegfallImNachhinein 55110 0 661321 = .ja ∧ wegfallImNachhinein 55110 0 661320 = .nein ∧
    wegfallImNachhinein 55110 6000000 0 = .offen := by decide

example : kleinunternehmerKindzeit 55110 true true 2750000 (55110 * 6) 6 = .ja ∧
    kleinunternehmerKindzeit 55110 true true 2750000 (55110 * 6 + 1) 6 = .nein ∧
    kleinunternehmerKindzeit 55110 true true 3100000 0 6 = .nein ∧
    kleinunternehmerKindzeit 55110 true true 0 0 0 = .nein := by decide

example : kuenstlerRuhen true true = true ∧ kuenstlerRuhen true false = false := by decide

example : unterbrechungMutterschaft true ⟨2026, 1, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ false = true ∧
    unterbrechungMutterschaft true ⟨2026, 1, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 2, 1⟩ ⟨2026, 1, 31⟩ false = false ∧
    unterbrechungMutterschaft true ⟨2026, 1, 1⟩ ⟨2026, 6, 30⟩ ⟨2025, 12, 1⟩ ⟨2025, 12, 31⟩ false = false ∧
    unterbrechungMutterschaft true ⟨2026, 1, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 2, 1⟩ ⟨2026, 7, 1⟩ false = false ∧
    unterbrechungMutterschaft true ⟨2026, 1, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ true = false := by decide

example : unterbrechungFamilienzeit true ⟨2026, 2, 1⟩ ⟨2026, 2, 1⟩ false = true ∧
    unterbrechungFamilienzeit true ⟨2026, 2, 1⟩ ⟨2026, 1, 31⟩ false = false ∧
    unterbrechungFamilienzeit false ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ false = false := by decide

example : pensionKvAusnahme true .ja false = .ja ∧ pensionKvAusnahme true .nein true = .ja ∧
    pensionKvAusnahme true .nein false = .nein ∧ pensionKvAusnahme true .offen false = .offen ∧
    pensionKvAusnahme false .ja true = .nein := by decide

example : pvAusnahmeAsvg false false true = true ∧ pvAusnahmeAsvg true false false = true ∧
    pvAusnahmeAsvg false false false = false ∧ pvAusnahmeDienst true true = true ∧ pvAusnahmeDienst false true = false := by
  decide

example : kleinunternehmerKindzeit 55110 true true 0 0 1 = .ja ∧ wegfallImNachhinein 55110 5600000 0 = .offen := by decide

example : unterbrechungMutterschaft true ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ false = true := by
  decide +kernel

end AustrianLawLean.GSVG.Ausnahmen
