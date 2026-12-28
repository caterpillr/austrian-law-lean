import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Spitalskosten vom Schädiger, Untersuchungshaft in der Psychiatrie, Einsatz des Bundesheeres (§§ 42e, 48, 50, 64 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 42e (`NOR40179644`), § 48 (`NOR40060888`), § 50 (`NOR12130410`), § 64 (`NOR40060903`).

* **Unfall durch fremdes Verschulden:** Der Anspruch auf Heilungskosten gegen den Schuldigen geht auf das öffentliche Spital über, aber nur bis zur Höhe der offenen Gebühr.
* **Untersuchungshaft:** Das Strafgericht darf jemanden zur Untersuchung seines Geisteszustands in eine öffentliche Psychiatrie einweisen, höchstens für die Dauer der Haft und nie länger als drei Monate.
* **Bundesrecht:** §§ 48, 50 und 64 gelten unmittelbar in ganz Österreich. § 42e steht bei den Grundsätzen für die Länder.
* **Seit wann:** § 42e gilt seit 24. Februar 2016, §§ 48 und 64 seit 1. Jänner 2005, § 50 seit 27. November 1993, je in dieser Fassung. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu `KAKuG §42e`, `§48`, `§50` und `§64`, dazu die Entscheidungstexte der Gerichte im Volltext. Zu §§ 42e und 48 war keine einschlägige dabei.

* **VwGH 28. 5. 2019, Ro 2017/15/0040:** Aus § 64 folgt, dass die Landesgesundheitsfonds von allen im Bundesrecht geregelten Abgaben befreit sind, außer von Gerichts- und Justizverwaltungsgebühren. Die Vereinbarung zwischen Bund und Ländern allein reicht dafür nicht.
* **VwGH 14. 11. 2006, 2005/05/0108:** Ob ein Spitalsbetreiber für Meldeauskünfte Verwaltungsabgaben zahlt, hängt davon ab, ob die Auskunft eine unmittelbare Voraussetzung dafür ist, dass er ihm übertragene Gesetze vollziehen kann (§ 78 Abs 1 AVG). Der VwGH stützt die mögliche Befreiung nicht auf § 64.
* **OLG Innsbruck 7. 5. 2025, 6 Bs 109/25t:** § 50 wird auch bei der Übergabehaft nach einem Europäischen Haftbefehl angewendet, dort »für die Dauer der Übergabehaft, längstens jedoch für drei Monate«.
* **OLG Innsbruck 17. 6. 2025, 6 Bs 158/25y:** Eine Beschuldigte kam zuerst nach § 50 ins Spital. Nach dem vorläufigen Gutachten folgte die vorläufige Unterbringung nach § 431 StPO. Sie ist etwas anderes und hier nicht erfasst.
* **OGH 9. 7. 2014, 7 Ob 107/14g:** Der OGH sagt nebenbei, dass für nach § 50 Eingewiesene die Regeln der Untersuchungshaft gelten, nicht das Unterbringungsgesetz. Der Patient in diesem Fall war nicht in Untersuchungshaft.
* **LG Feldkirch 4. 7. 2011, 2 R 187/11g:** Ob einzelne Maßnahmen im Spital zulässig sind, prüft auch bei ihnen das Unterbringungsgericht nach dem Unterbringungsgesetz.

## Zweifel

* **Sozialversicherte Patienten:** Bei ihnen geht der Schadenersatz nach § 332 ASVG auf die Kasse über, auch für Aufwendungen des Landesgesundheitsfonds. Für § 48 bleibt nur, was an Gebühr noch offen ist.
* **Haftung ohne Verschulden:** § 48 nennt nur Erkrankungen durch Verschulden. Haftet der Dritte aus einem anderen Grund, etwa als Halter eines Autos, überträgt § 48 nach dem Wortlaut nichts. Das Ergebnis ist `offen`.
* **Rechte im Spital (§ 50):** OGH und LG Feldkirch sehen verschieden, ob das Unterbringungsgesetz für nach § 50 Eingewiesene gilt. Das Modell berechnet dazu nichts.
* **Letzter Tag der drei Monate (§ 50):** Ob der gleichnamige Tag drei Monate später noch dazugehört, sagt § 50 nicht. Er ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p50/t1/satz2: Die Psychiatrie muss die Person aufnehmen, untersuchen und das Gericht unverzüglich informieren, Pflicht ohne weitere Bedingung.
* @nicht-modelliert 10010285/p50/t1/satz3: Danach muss die Person zum Strafgericht zurück, Pflicht ohne Bedingung.
* @nicht-modelliert 10010285/p64/t1/satz1: Öffentliche Spitäler zahlen für Eingaben nach diesem Gesetz keine Stempel- und Rechtsgebühren, Befreiung ohne Rechnung.
* @nicht-modelliert 10010285/p64/t1/satz2: Auf den Kostenbeitrag fällt keine Umsatzsteuer an, Befreiung ohne Rechnung.
* @nicht-modelliert 10010285/p64/t1/satz3: Steuerbefreiung der Landesgesundheitsfonds.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 42e, 48, 50, 64 KAKuG: Heilungskosten vom Schädiger, Einweisung aus der Untersuchungshaft in die Psychiatrie, Ausnahmen beim Einsatz des Bundesheeres | `schaediger_zahlt_spital`, `untersuchungshaft_drei_monate`

namespace AustrianLawLean.KAKuG.SchadenersatzUndGericht

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- § 48: Wie viel vom Anspruch auf Heilungskosten geht auf das Spital über, in Cent? `verschulden`: Die Krankheit oder Verletzung geht auf ein Verschulden zurück, für das ein Dritter haftet. `heilungskosten`: Anspruch des Patienten gegen ihn auf Ersatz der Heilungskosten. `offeneGebuehr`: noch nicht bezahlte Gebühr. `erfasst`: öffentliches Spital, nach § 42d Abs 2 auch ein militärisches. `none`: Es ist `offen`, § 48 nennt nur diese Spitäler und nur Verschulden.
    * @key 10010285/p48/t1 -/
def uebergang (erfasst verschulden : Bool) (heilungskosten offeneGebuehr : Nat) : Option Nat :=
  if erfasst && verschulden then some (min heilungskosten offeneGebuehr) else none

/-- **Der Schuldige zahlt das Spital:** Sind von der Gebühr noch 3 000 Euro offen und schuldet der Unfallgegner 5 000 Euro Heilungskosten, bekommt das Spital 3 000. Ist die Gebühr bezahlt, bekommt es nichts. -/
theorem schaediger_zahlt_spital :
    uebergang true true 500000 300000 = some 300000 ∧ uebergang true true 200000 300000 = some 200000 ∧ uebergang true true 500000 0 = some 0 ∧ uebergang false true 500000 300000 = none ∧ uebergang true false 500000 300000 = none := by decide

/-- § 50 Satz 1: Darf die Person aus der Untersuchungshaft heute noch zur Beobachtung in der öffentlichen Psychiatrie sein? `beginn`: Tag der Einweisung. `haftDauertAn`: Die Untersuchungshaft ist noch aufrecht, oder die Übergabehaft (OLG Innsbruck 6 Bs 109/25t). `zurUntersuchung`: Die Einweisung dient der Untersuchung und Beobachtung des Geisteszustands. Liegt `heute` vor `beginn`, stimmen die Daten nicht, das Ergebnis ist `offen`.
    * @key 10010285/p50/t1/satz1 -/
def nochEingewiesen (beginn heute : Datum) (haftDauertAn zurUntersuchung : Bool) : Wertung :=
  let grenze := beginn.plusMonate 3
  if !beginn.le heute then .offen
  else if !(haftDauertAn && zurUntersuchung) then .nein
  else if heute = grenze then .offen
  else ofBool (heute.le grenze)

/-- **Untersuchungshaft in der Psychiatrie:** höchstens drei Monate. Wer am 11. Jänner 2027 eingewiesen wird, darf am 10. April noch dort sein, am 12. nicht mehr. Endet die Haft früher, endet auch die Einweisung. -/
theorem untersuchungshaft_drei_monate :
    nochEingewiesen ⟨2027, 1, 11⟩ ⟨2027, 4, 10⟩ true true = .ja ∧ nochEingewiesen ⟨2027, 1, 11⟩ ⟨2027, 4, 11⟩ true true = .offen ∧ nochEingewiesen ⟨2027, 1, 11⟩ ⟨2027, 4, 12⟩ true true = .nein ∧
    nochEingewiesen ⟨2027, 1, 11⟩ ⟨2027, 2, 1⟩ false true = .nein ∧ nochEingewiesen ⟨2027, 1, 11⟩ ⟨2027, 2, 1⟩ true false = .nein ∧
    nochEingewiesen ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ true true = .ja ∧ nochEingewiesen ⟨2027, 1, 11⟩ ⟨2027, 1, 10⟩ true true = .offen := by decide

/-- § 42e: Darf man im Einsatz des Bundesheeres von den Spitalsregeln abweichen? `einsatz`: Einsatz nach § 2 Abs 1 lit a bis d Wehrgesetz 2001. `fuerVersorgung`: Es geht darum, die Sanitätsversorgung aufrechtzuerhalten. `zwingend`: Es ist zwingend notwendig.
    * @key 10010285/p42e/t1 -/
def abweichenImEinsatz (einsatz fuerVersorgung : Bool) (zwingend : Wertung) : Wertung := und (ofBool (einsatz && fuerVersorgung)) zwingend

/-- **Einsatz des Bundesheeres:** Abweichen darf man nur, wenn es für die Versorgung zwingend notwendig ist. -/
theorem abweichen_nur_im_einsatz :
    abweichenImEinsatz true true .ja = .ja ∧ abweichenImEinsatz false true .ja = .nein ∧ abweichenImEinsatz true false .ja = .nein ∧ abweichenImEinsatz true true .nein = .nein := by decide

end AustrianLawLean.KAKuG.SchadenersatzUndGericht
