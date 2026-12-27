import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Darf mich die Polizei bewachen, auch wenn ich nicht will? (§§ 48, 48a, 49 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 48 (`NOR12063350`) und § 49 (`NOR12063351`) in Kraft ab 1. Mai 1993, § 48a (`NOR12065561`) in Kraft ab 1. August 1996.

* **Bewachen:** Die Polizei darf Menschen und Sachen bewachen, wenn ein gefährlicher Angriff bevorsteht.
* **Ablehnen:** Der Eigentümer kann die Bewachung seiner Sachen ablehnen. Für bedrohte Menschen sieht das Gesetz keine Ablehnung vor.
* **In die Wohnung:** Dazu braucht die Polizei bei der Bewachung die Zustimmung.
* **Katastrophen:** Bei außergewöhnlich großen Gefahren darf die Behörde allgemeine Anordnungen mit Verordnung treffen.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 48, 48a und 49 SPG.

* **VfGH B1499/00** (Dokumentnummer `JFR_09989075_00B01499_01`), zu § 48a: Die Behörde muss darlegen, dass die Überwachung »im Interesse der Aufrechterhaltung der öffentlichen Ruhe, Ordnung und Sicherheit gelegen ist«. Ob ein Veranstalter die Auflagen des Veranstaltungsrechts einhält, überwacht das Land.
* **VfGH V15/2014** (`ECLI:AT:VFGH:2014:V15.2014`), Vermummungsverbot nach § 49: zurückgewiesen, ohne Aussage zu den Voraussetzungen der Verordnung.

## Befunde

* **Personenschutz ablehnen** (`spg_bewachung_ablehnen`): Bei Sachen gibt das Gesetz dem Eigentümer dieses Recht, bei völkerrechtlicher Verpflichtung dem Völkerrechtssubjekt nach Maßgabe der Rechtsvorschriften. Zu bedrohten Menschen sagt es nichts, daher `offen`. In nicht öffentliche Räume darf die Polizei zum Bewachen nur mit Zustimmung dessen, der darüber verfügt.
* **Kein Anspruch auf Bewachung:** § 48 ermächtigt die Polizei. Ob sie nach § 22 schützen muss, regelt ein anderes Modul (`SPG.VorbeugenderSchutz`).
* **Keine neuen Befugnisse durch Verordnung** (`spg_notverordnung`): Auch in einer Katastrophe darf die Verordnung der Polizei nur geben, was das Gesetz schon kennt.

## Auslegung

* **Personenschutz gegen den Willen:** Aus dem Schweigen des Gesetzes folgt nicht sicher, dass man sie dulden muss. Ob die Bewachung gegen den Willen verhältnismäßig ist, bleibt jedenfalls zu prüfen.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. §§ 48 und 49 gelten so seit 1. Mai 1993, § 48a seit 1. August 1996.

## Nicht modelliert

* Höhe der Überwachungsgebühren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48, 48a, 49 SPG, VfGH B1499/00 | `spg_bewachung`, `spg_bewachung_ablehnen`, `spg_bewachung_betreten`, `spg_ueberwachung_veranstaltung`, `spg_notverordnung`

namespace AustrianLawLean.SPG.Bewachung

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Wen oder was die Polizei bewacht und warum. -/
inductive Bewacht where
  /-- Angriff gegen Leben, Gesundheit oder Freiheit eines Menschen steht bevor. -/
  | mensch (angriffAnzunehmen : Wertung)
  /-- Angriff auf die Handlungsfähigkeit eines obersten Staatsorgans steht bevor. -/
  | staatsorgan (angriffAnzunehmen : Wertung)
  /-- Angriff gegen Eigentum oder Umwelt in großem Ausmaß steht bevor. -/
  | sacheGrossesAusmass (angriffAnzunehmen : Wertung)
  /-- Der Sache droht Beschädigung oder Wegnahme. `selbstSchuetzbar`: Eigentümer oder Besitzer kann sie selbst schützen. `sicherstellbar`: Die Polizei kann sie nach § 42 Abs 1 Z 3 an sich nehmen. -/
  | sacheUngeschuetzt (droht selbstSchuetzbar sicherstellbar : Wertung)
  /-- Das Völkerrecht verpflichtet Österreich dazu. -/
  | voelkerrecht (verpflichtet : Wertung)
  deriving DecidableEq, Repr

/-- § 48 Abs 1 bis 4: Darf die Polizei bewachen?
    * @key p48/abs1
    * @key p48/abs2
    * @key p48/abs3/satz1
    * @key p48/abs3/z1
    * @key p48/abs3/z2
    * @key p48/abs4 -/
def Bewacht.erlaubt : Bewacht → Wertung
  | .mensch w | .staatsorgan w | .sacheGrossesAusmass w | .voelkerrecht w => w
  | .sacheUngeschuetzt droht selbst sicherstellbar => und droht (und (nicht selbst) (nicht sicherstellbar))

/-- § 48 Abs 5 Satz 2: Kann der, den es angeht, die Bewachung ablehnen? Bei Sachen der Eigentümer. Bei völkerrechtlicher Verpflichtung das Völkerrechtssubjekt, aber nur nach Maßgabe der Rechtsvorschriften, daher `offen`. Zum bewachten Menschen und zum Staatsorgan sagt § 48 nichts, auch das ist `offen`.
    * @key p48/abs5/satz2
    * @key p48/abs5/z1
    * @key p48/abs5/z2
    * @key p48/abs5/s1 -/
def Bewacht.kannAblehnen : Bewacht → Wertung
  | .sacheGrossesAusmass _ | .sacheUngeschuetzt .. => ja
  | .mensch _ | .staatsorgan _ | .voelkerrecht _ => offen

/-- § 48 Abs 5 Satz 1: Darf die Polizei zum Bewachen auf das Grundstück oder in den Raum?
    * @key p48/abs5/satz1 -/
def betretenZumBewachen (allgemeinZugaenglich zustimmung : Bool) : Bool := allgemeinZugaenglich || zustimmung

/-- § 48a: Muss die Behörde die Überwachung eines Vorhabens, etwa einer Veranstaltung, mit Bescheid anordnen? Ein Antrag des Veranstalters ist nicht nötig. Erforderlich ist sie nur für die öffentliche Ruhe, Ordnung und Sicherheit, nicht um Auflagen des Veranstaltungsrechts zu kontrollieren (VfGH B1499/00).
    * @key p48a/t1 -/
def ueberwachungAnordnen (besondereUeberwachungErforderlich gebuehrVoraussetzungen : Wertung) : Wertung := und besondereUeberwachungErforderlich gebuehrVoraussetzungen

/-- Was eine Verordnung nach § 49 enthält. -/
structure Notverordnung where
  /-- Allgemeine Gefahren für Leben, Gesundheit oder Vermögen in außergewöhnlich großem Umfang. -/
  ausserordentlicheGefahr : Wertung
  /-- Sie droht Zwangsgewalt oder Verwaltungsstrafe an. -/
  drohtFolgeAn : Bool
  /-- Mit Zwang betraut sie nur Organe des öffentlichen Sicherheitsdienstes. -/
  nurPolizei : Bool
  /-- Sie gibt ihnen Befugnisse, die das SPG nicht kennt. -/
  neueBefugnisse : Bool
  deriving DecidableEq, Repr

/-- § 49 Abs 1 und 2: Ist die Verordnung erlaubt?
    * @key p49/abs1/satz1
    * @key p49/abs1/satz2
    * @key p49/abs2 -/
def Notverordnung.erlaubt (n : Notverordnung) : Wertung := und n.ausserordentlicheGefahr (ofBool (n.drohtFolgeAn && n.nurPolizei && !n.neueBefugnisse))

/-- § 49 Abs 3: Muss die Behörde sie aufheben?
    * @key p49/abs3 -/
def mussAufheben (grundBestehtNoch : Wertung) : Wertung := nicht grundBestehtNoch

/-- Bewacht wird bei bevorstehendem Angriff. Sachen, die sonst jemand schützen oder die Polizei mitnehmen kann, bewacht sie nicht. -/
theorem spg_bewachung :
    (Bewacht.mensch ja).erlaubt = ja ∧ (Bewacht.mensch nein).erlaubt = nein ∧ (Bewacht.staatsorgan offen).erlaubt = offen ∧ (Bewacht.sacheGrossesAusmass ja).erlaubt = ja ∧
    (Bewacht.voelkerrecht ja).erlaubt = ja ∧ (Bewacht.sacheUngeschuetzt ja nein nein).erlaubt = ja ∧ (Bewacht.sacheUngeschuetzt ja ja nein).erlaubt = nein ∧
    (Bewacht.sacheUngeschuetzt ja nein ja).erlaubt = nein ∧ (Bewacht.sacheUngeschuetzt nein nein nein).erlaubt = nein := by
  decide

/-- Befund: Der Eigentümer kann die Bewachung seiner Sache ablehnen. Für den bedrohten Menschen regelt das Gesetz es nicht. -/
theorem spg_bewachung_ablehnen :
    (Bewacht.sacheGrossesAusmass ja).kannAblehnen = ja ∧ (Bewacht.sacheUngeschuetzt ja nein nein).kannAblehnen = ja ∧ (Bewacht.mensch ja).kannAblehnen = offen ∧
    (Bewacht.staatsorgan ja).kannAblehnen = offen ∧ (Bewacht.voelkerrecht ja).kannAblehnen = offen := by
  decide

/-- In nicht allgemein zugängliche Räume darf die Polizei zum Bewachen nur mit Zustimmung. -/
theorem spg_bewachung_betreten :
    betretenZumBewachen true false = true ∧ betretenZumBewachen false true = true ∧ betretenZumBewachen false false = false := by
  decide

/-- Die Überwachung einer Veranstaltung ordnet die Behörde an, wenn sie erforderlich ist und Gebühren anfallen. -/
theorem spg_ueberwachung_veranstaltung :
    ueberwachungAnordnen ja ja = ja ∧ ueberwachungAnordnen ja nein = nein ∧ ueberwachungAnordnen nein ja = nein ∧ ueberwachungAnordnen offen ja = offen := by
  decide

/-- Befund: Auch in einer Katastrophe darf die Verordnung der Polizei keine neuen Befugnisse geben. Fällt der Grund weg, ist sie aufzuheben. -/
theorem spg_notverordnung :
    Notverordnung.erlaubt ⟨ja, true, true, false⟩ = ja ∧ Notverordnung.erlaubt ⟨ja, true, true, true⟩ = nein ∧ Notverordnung.erlaubt ⟨ja, true, false, false⟩ = nein ∧
    Notverordnung.erlaubt ⟨ja, false, true, false⟩ = nein ∧ Notverordnung.erlaubt ⟨nein, true, true, false⟩ = nein ∧ Notverordnung.erlaubt ⟨offen, true, true, false⟩ = offen ∧
    mussAufheben nein = ja ∧ mussAufheben ja = nein ∧ mussAufheben offen = offen := by
  decide

end AustrianLawLean.SPG.Bewachung
