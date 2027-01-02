import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Flurverfassungs-Landesgesetz 1975: Grenzen der Abfindung (§ 17 Abs 5, 7, 9)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Flurverfassungs-Landesgesetz 1975 – NÖ FLG (Gesetzesnummer `20000625`), Gesamtfassung abgerufen am 2. Jänner 2027
(Zwischenspeicher `.ris-cache/GF_LrNO_20000625_2027-01-02.html`).
Fassung: § 17 (`LNO40005045`, seit 1. Jänner 2015; keine frühere Fassung im Zwischenspeicher).

Wortlaut (Auszug):

* § 17 Abs 5 Satz 2: „Der Unterschied zwischen dem Abfindungsanspruch und dem Wert der Grundabfindung darf nicht mehr als 5 % des
  Wertes des Abfindungsanspruches betragen und ist in Geld auszugleichen.“
* § 17 Abs 6 Satz 4: „Unvermeidliche Abweichungen sind bis einschließlich 10 % dieses Verhältnisses zulässig, wenn dadurch, unter Bedachtnahme auf die Interessen der Parteien, ein größerer Zusammenlegungserfolg, eine bessere Ausformung oder sonstige Vorteile erzielt werden können.“
* § 17 Abs 7: „Bei Waldabfindungen darf der Unterschied zum eingebrachten Wirtschaftswald sowohl an Fläche als auch an Bestandeswert
  jeweils nicht mehr als 30 % betragen.“
* § 17 Abs 9: „Die Behörde darf einer Partei eine Grundabfindung zuweisen, die von den Bestimmungen der Abs. 1, 5, 6 und 7 abweicht,
  sofern die Partei dem schriftlich oder niederschriftlich zustimmt.“ Satz 2: „Diese Zustimmung muß sich auf Art und Ausmaß der
  Abweichung beziehen.“

## Geltungsbeginn

Die Fassung des § 17 gilt seit 1. Jänner 2015 (`LNO40005045`, keine ältere Fassung im Zwischenspeicher). Für Fälle vor diesem Tag
sagt `toleranzstatusAm` `offen`.

## Lesarten und Annahmen

* **Bezugsgröße des Prozentsatzes bei § 17 Abs 5:** der Abfindungsanspruch (so der Wortlaut). Die Zahlen sind in derselben Einheit
  anzugeben (Punkte oder Geld in Cent); der Vergleich ist exakt, ohne Rundung: `100 · Unterschied ≤ 5 · Anspruch`.
* **Bezugsgröße bei § 17 Abs 7:** eingebrachter Wirtschaftswald (Lesart; der Text sagt „zum eingebrachten Wirtschaftswald“). Fläche
  in Quadratmetern, Bestandeswert in Cent, jeweils getrennt geprüft (`jeweils`).
* **Abs 6 Satz 4** (Verhältnis Fläche zu Wert): Bezugsgröße ist das Verhältnis der eingebrachten Grundstücke. Die Grundaufbringung nach § 13 Abs 2 ist nicht verrechnet; die Funktion gilt nur, wenn keine Aufbringung den Vergleich verschiebt (Eingabe: die eingebrachten Werte, ohne Aufbringung). Der Vorteil ist eine Wertung.
* **Wirtschaftswald** ist nach § 17 Abs 7 Satz 2 die Waldfläche, die weder forstrechtlichen Beschränkungen unterliegt noch
  Waldboden außer Ertrag ist. Die beiden Fakten sind Eingaben.
* **Abs 9 und die Grenze.** Eine Zustimmung nach Abs 9 macht nur dann eine Abweichung zulässig, wenn sie schriftlich oder
  niederschriftlich erteilt wurde (Abs 9 Satz 1) und sich auf Art und Ausmaß bezieht (Abs 9 Satz 2). Ob das erfüllt ist,
  ist eine Wertung (Eingabe `zustimmungGueltig`).

## Befunde

* Eine Grundabfindung innerhalb der Grenze des Abs 5 verlangt keine Zustimmung (`toleranzstatus` gibt `ja`, auch wenn die Zustimmung
  `offen` ist). Eine Abweichung darüber ist nur mit gültiger Zustimmung zulässig; ohne sie `nein`.
* Die Funktionen prüfen je eine Grenze (Abs 5, Abs 6 Satz 4, Abs 7); keine Funktion verbindet sie. `toleranzstatus` mit der Grenze des
  Abs 5 sagt daher nur, dass diese Grenze nicht entgegensteht, nicht, dass die Zuweisung insgesamt zulässig ist. Abs 1 und Abs 6 Satz 1 bis 3
  und 5 sind nicht modelliert.

## Rechtsprechung

Suche im RIS (Vwgh, Rechtssätze zu `FlVfLG NÖ 1975 §17`, 140 Treffer, 2. Jänner 2027; nicht alle gelesen, gezielt nach Stichworten
durchsucht). Ältere Rechtssätze nennen die heutige Regel des § 17 Abs 6 noch als Abs 8.

* VwGH 2013/07/0014, 23. 4. 2014 (ECLI:AT:VWGH:2014:2013070014.X02), zu § 17 Abs 5: der Geldausgleich gemäß § 17 Abs. 5 dient »dem Ausgleich der Differenz
  zwischen Abfindungsanspruch und dem Wert der Grundabfindung, nicht jedoch der Abgeltung« eines anderen Werts.
* VwGH 2005/07/0066, 6. 7. 2006 (ECLI:AT:VWGH:2006:2005070066.X02): Maßstab ist die Abfindung der jeweiligen Partei.
* VwGH 99/07/0156, 12. 12. 2002 (ECLI:AT:VWGH:2002:1999070156.X02): Die Gesetzmäßigkeit der Abfindung kann »nicht an Einzelvergleichen, sondern nur am Ergebnis der Gegenüberstellung der Gesamtabfindung mit dem gesamten Altbestand gemessen werden«. Die Funktionen rechnen deshalb nur mit den Summen der Partei.
* VwGH 85/07/0020, 16. 3. 1989 (ECLI:AT:VWGH:1989:1985070020.X03), zum heutigen Abs 6 Satz 4: Sind für eine Partei die Zusammenlegungsziele nicht erreicht, darf vom Flächen-Wert-Verhältnis auch innerhalb der Toleranzgrenze nicht abgewichen werden. Im Modell gehört das zum Merkmal `vorteil`.
* VwGH 85/07/0256, 28. 10. 1986 (ECLI:AT:VWGH:1986:1985070256.X02): Bei Vorteilen und Abweichungen innerhalb des Rahmens ist der Zusammenlegungsplan nicht rechtswidrig.

## Nicht modelliert

* § 17 Abs 1 bis 4 und 8: Abfindungsanspruch nach Gruppen, Geldabfindung, Verwendung des Geldes, Form und Lage der Grundabfindung,
  Austausch in einem anderen Verfahren (Wertung, Form oder Verfahren, keine Zahl).
* § 17 Abs 6 Satz 1 bis 3 und 5 (günstige Form, Betriebserfolg, Umstellung des Betriebs): Wertungen ohne Zahl.
* @nicht-modelliert 20000625/p17/abs1: Abfindungsanspruch der Parteien und Miteigentümer, Zuordnung der Gruppen, keine Zahl.
* @nicht-modelliert 20000625/p17/abs2: Geldabfindung nur mit Zustimmung der Partei und der Rechteinhaber; die Zustimmungen sind Wertungen ohne Rechenschritt.
* @nicht-modelliert 20000625/p17/abs3: Verwendung des Geldes (allgemeines Interesse, gemeinsame Anlagen, Grundzuteilungen gegen Geld); Wertungen.
* @nicht-modelliert 20000625/p17/abs4: Form der Zustimmung (schriftlich oder niederschriftlich) ist als Eingabe `zustimmungGueltig` zu Abs 9 vorausgesetzt, nicht eigens gebaut.
* @nicht-modelliert 20000625/p17/abs5/satz1: „angemessene Genauigkeit“ ist ohne eigenes Maß; gerechnet ist die 5-%-Grenze des Satzes 2.
* @nicht-modelliert 20000625/p17/abs5/satz3: Ausgleich von Wertänderungen nach § 12 Abs 2 in Geld; kein Betrag genannt.
* @nicht-modelliert 20000625/p17/abs6/satz1: günstige Form und Größe, ausreichende Erschließung; Wertungen, die neben den Grenzen erfüllt sein müssen.
* @nicht-modelliert 20000625/p17/abs6/satz2: Entsprechung in Art und Bewirtschaftung, mindestens gleicher Betriebserfolg; Wertungen, die neben den Grenzen erfüllt sein müssen.
* @nicht-modelliert 20000625/p17/abs6/satz3: Das Verhältnis hat „möglichst“ zu entsprechen; gerechnet ist die Grenze des Satzes 4.
* @nicht-modelliert 20000625/p17/abs6/satz5: keine vollständige Umstellung des Wirtschaftsbetriebes; Wertung, die neben den Grenzen erfüllt sein muss.
* @nicht-modelliert 20000625/p17/abs8: Austausch der Grundabfindung in einem anderen Verfahren; Festlegung durch den Zusammenlegungsplan jenes Verfahrens.
* § 24 Abs 4 (Geldausgleich für den Waldbestand) und § 26a (gesetzwidrige Abfindung als Verletzung der Abs 5 und 6, Frist): nicht modelliert.
* § 17 Abs 5 Satz 1 (angemessene Genauigkeit der Bemessung): Wertung ohne Zahl.
* § 17 Abs 5 Satz 3: Wertänderungen nach § 12 Abs 2 sind in Geld auszugleichen (Betrag nach Neubewertung, nicht modelliert).
* Die Zahl der Grundzuteilungen und Geldleistungen (§ 17 Abs 2 bis 4) ist eine Eingabe, nicht geprüft. Das Verhältnis der Punkte zu den Ertragswerten nach § 11 Abs 2 Z 2 ist im Modul `NOeFLG.Bewertung` nicht gebaut.

-/

-- Modultabelle: § 17 Abs 5, 6 Satz 4, 7 und 9 NÖ FLG (Grenzen der Abfindung, Zustimmung) | `verhaeltnis_zehn_prozent_grenze`

namespace AustrianLawLean.NOeFLG.Abfindung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Der Unterschied zweier Werte in derselben Einheit (ohne negatives Vorzeichen). -/
def unterschied (a b : Nat) : Nat := max a b - min a b

/-- § 17 Abs 5 Satz 2: Der Unterschied zwischen Abfindungsanspruch und Grundabfindung darf nicht mehr als
    5 % des Abfindungsanspruches betragen. Exakt: `100 · Unterschied ≤ 5 · Anspruch`.
    @key 20000625/p17/abs5/satz2
    -/
def fuenfProzentToleranzEingehalten (anspruch grundabfindung : Nat) : Bool :=
  100 * unterschied anspruch grundabfindung ≤ 5 * anspruch

/-- § 17 Abs 7: Bei Waldabfindungen darf der Unterschied zum eingebrachten Wirtschaftswald an Fläche und an
    Bestandeswert jeweils höchstens 30 % betragen (Lesart: Bezugsgröße der eingebrachte Wirtschaftswald). Exakt ohne Rundung.
    @key 20000625/p17/abs7
    -/
def dreissigProzentWaldEingehalten (eingebrachtFlaeche abfindFlaeche eingebrachtWert abfindWert : Nat) : Bool :=
  100 * unterschied abfindFlaeche eingebrachtFlaeche ≤ 30 * eingebrachtFlaeche &&
    100 * unterschied abfindWert eingebrachtWert ≤ 30 * eingebrachtWert

/-- § 17 Abs 7 Satz 2: Wirtschaftswald sind Waldflächen, die weder forstrechtlichen Beschränkungen unterliegen
    noch Waldboden außer Ertrag sind. Die beiden Fakten sind Eingaben.
    @key 20000625/p17/abs7/satz2
    -/
def istWirtschaftswald (forstrechtlichBeschraenkt waldbodenAusserErtrag : Bool) : Bool :=
  !forstrechtlichBeschraenkt && !waldbodenAusserErtrag

/-- § 17 Abs 9: Eine Abweichung von den Grenzen des Abs 5 und 7 ist zulässig, wenn die Partei schriftlich oder
    niederschriftlich zustimmt und die Zustimmung Art und Ausmaß der Abweichung bezieht (`zustimmungGueltig`, eine Wertung, die der
    Aufrufer aus den Tatsachen bildet). Innerhalb der Grenze ist keine Zustimmung nötig: `ja`, auch bei `offen` der Zustimmung.
    Sonst entscheidet die Zustimmung: `ja`, `nein` oder `offen` (Befund im Kopf: nur zu den Grenzen der Abs 5 und 7).
    @key 20000625/p17/abs9
    -/
def toleranzstatus (eingehalten : Bool) (zustimmungGueltig : Wertung) : Wertung :=
  if eingehalten then .ja else zustimmungGueltig

/-- Geltungsbeginn der Fassung des § 17 (1. Jänner 2015). -/
def geltungsbeginn17 : Datum := ⟨2015, 1, 1⟩

/-- § 17 Abs 5, 7 und 9 am Stichtag `stichtag` (Tag der Zuweisung): vor dem Geltungsbeginn der Fassung `offen`, sonst wie `toleranzstatus`. -/
def toleranzstatusAm (stichtag : Datum) (eingehalten : Bool) (zustimmungGueltig : Wertung) : Wertung :=
  if Datum.lt stichtag geltungsbeginn17 then .offen else toleranzstatus eingehalten zustimmungGueltig

/-- § 17 Abs 6 Satz 4 : Das Verhältnis Fläche zu Wert der Grundabfindungen weicht vom Verhältnis der
    eingebrachten Grundstücke um höchstens 10 % ab. Bezugsgröße ist das eingebrachte Verhältnis `ef / ew`; die Abweichung
    `af / aw` ist exakt geprüft als `10 · |af · ew − ef · aw| ≤ ef · aw` (Multiplikation mit `aw · ew`, ohne Rundung).
    @key 20000625/p17/abs6/satz4
    -/
def verhaeltnis10ProzentEingehalten (einbringFlaeche einbringWert abfindFlaeche abfindWert : Nat) : Bool :=
  10 * unterschied (abfindFlaeche * einbringWert) (einbringFlaeche * abfindWert) ≤ einbringFlaeche * abfindWert

/-- § 17 Abs 6 Satz 4 und Abs 9: ohne Abweichung `ja`. Innerhalb der 10 % ist sie zulässig, wenn sie unvermeidlich ist und Vorteile
    bringt (`und`), oder wenn die Partei zustimmt (Abs 9). Außerhalb der 10 % entscheidet allein die Zustimmung (Abs 9). -/
def verhaeltnisZulaessig (keineAbweichung eingehalten : Bool) (unvermeidlich vorteil zustimmungGueltig : Wertung) : Wertung :=
  if keineAbweichung then (if eingehalten then .ja else .offen)
  else if eingehalten then AustrianLawLean.Grundlagen.Wertung.Wertung.oder
    (AustrianLawLean.Grundlagen.Wertung.Wertung.und unvermeidlich vorteil) zustimmungGueltig
  else zustimmungGueltig

/-! ## Sätze -/

/-- Beispiel: Eingebracht 1 000 m² für 10 000 Cent; ausgewiesen 1 100 m² für 10 000 Cent (genau 10 %) ist innerhalb, 1 101 m² nicht. -/
theorem verhaeltnis_zehn_prozent_grenze :
    verhaeltnis10ProzentEingehalten 1000 10000 1100 10000 = true ∧
      verhaeltnis10ProzentEingehalten 1000 10000 1101 10000 = false := by
  decide

/-- Ohne Abweichung ist alles `ja`; innerhalb der 10 % ohne Vorteil und ohne Zustimmung `nein`, mit offener Zustimmung `offen`. -/
example : verhaeltnisZulaessig true true .nein .nein .nein = .ja ∧
    verhaeltnisZulaessig false true .nein .ja .nein = .nein ∧
    verhaeltnisZulaessig false true .ja .offen .nein = .offen ∧
    verhaeltnisZulaessig false false .nein .ja .nein = .nein ∧
    verhaeltnisZulaessig false false .nein .ja .ja = .ja := by
  decide

end AustrianLawLean.NOeFLG.Abfindung
