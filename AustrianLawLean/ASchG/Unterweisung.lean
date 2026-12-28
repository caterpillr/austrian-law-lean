import AustrianLawLean.Grundlagen.Wertung

/-!
# Information und Unterweisung am Arbeitsplatz (§§ 12, 14 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 12 (`NOR12108909`), § 14 (`NOR40026121`).

* **Wann:** vor dem ersten Arbeitstag an der neuen Stelle, bei Versetzung und bei neuen Maschinen, Stoffen oder Verfahren.
* **Wie:** in der Arbeitszeit, verständlich, dem Erfahrungsstand angepasst und mit Nachweis. Wer nicht gut genug Deutsch kann, muss in seiner Sprache oder einer anderen verständlichen Sprache unterwiesen werden.
* **Verstanden:** Der Arbeitgeber muss sich davon überzeugen, dass die Unterweisung verstanden wurde.
* **Einzelne nicht informieren:** Das geht nur bei der Information, nicht bei der Unterweisung, und nur wenn es eine Sicherheitsvertrauensperson oder einen Betriebsrat gibt und deren Information genügt.
* **Seit wann:** § 14 gilt in dieser Fassung seit 1. Jänner 2002, § 12 seit 1. Jänner 1995. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §12` und `§14`.

* **VwGH 2013/02/0203, 20. 11. 2013** (`ECLI:AT:VWGH:2013:2013020203.X03`) und 2006/02/0235 (24. 11. 2006): Der Nachweis der Unterweisung muss »im Zeitpunkt der Übertretung bereits vorhanden gewesen sein«. Später nachreichen genügt nicht.
* **OGH 2 Ob 174/11v, 14. 2. 2012** (RS0127678): Dass eine Sicherheitsfachkraft die Unterweisung selbst machen muss, lässt sich aus ihren Aufgaben »nicht zwingend ableiten«.
* **OGH 10 ObS 84/95, 8. 6. 1995** (RS0061674): Fehlt der Hinweis auf eine Gefahr, die der Arbeiter schon kannte, ist das nicht ohne Weiteres grob fahrlässig.

## Zweifel

* **Nach einem Unfall:** Eine neue Unterweisung ist nur nötig, wenn sie zur Verhütung weiterer Unfälle „nützlich erscheint“. Das ist Eingabe des Modells.
* **Wie oft wiederholen:** Das Gesetz nennt keinen festen Abstand. Eine Verordnung oder die eigene Gefahrenbeurteilung kann einen vorsehen.

## Nicht modelliert

* @nicht-modelliert 10008910/p12/abs1/satz1: allgemeine Pflicht zur Information.
* @nicht-modelliert 10008910/p12/abs1/satz2: Zweck der Information.
* @nicht-modelliert 10008910/p12/abs2/satz2: Wiederholen der Information.
* @nicht-modelliert 10008910/p12/abs5/satz3: Aushang.
* @nicht-modelliert 10008910/p12/abs6/satz2: Maßstab für das Entfallen der Information.
* @nicht-modelliert 10008910/p12/abs7: Gibt es keine Vertretung, sind alle über die Angelegenheiten des § 11 Abs 7 zu informieren und bekommen dessen Unterlagen. Welche Unterlagen das sind, steht in `ASchG.Mitsprache.einsicht`.
* @nicht-modelliert 10008910/p14/abs1/satz1: allgemeine Pflicht zur Unterweisung.
* @nicht-modelliert 10008910/p14/abs1/satz4: Beiziehen von Fachleuten.
* @nicht-modelliert 10008910/p14/abs3/satz1: Ausrichtung auf den Arbeitsplatz.
* @nicht-modelliert 10008910/p14/abs3/satz2: Anpassung an neue Gefahren.
* @nicht-modelliert 10008910/p14/abs3/satz3: Betriebsstörungen als Inhalt.
* @nicht-modelliert 10008910/p14/abs5/satz2: Betriebsanweisungen.
* @nicht-modelliert 10008910/p14/abs5/satz3: Aushang.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12, 14 ASchG: Unterweisung vor Arbeitsbeginn, in der Arbeitszeit, verständlich, mit Nachweis | `unterweisung_vor_beginn`, `unterweisung_nur_mit_nachweis`, `unterweisung_in_verstaendlicher_sprache`

namespace AustrianLawLean.ASchG.Unterweisung

open Grundlagen.Wertung (Wertung)

/-- Anlass für eine Unterweisung (§ 14 Abs 2 und Abs 3 Satz 4). -/
inductive Anlass where
  | ersterEinsatz
  /-- Versetzung oder anderer Aufgabenbereich. -/
  | neueAufgabe
  | neuesArbeitsmittel
  | neuerArbeitsstoff
  | neuesVerfahren
  /-- Unfall oder Beinaheunfall. `nuetzlich`: Eine Unterweisung erscheint zur Verhütung weiterer Unfälle nützlich. -/
  | unfall (nuetzlich : Wertung)
  /-- Zeitablauf. `festgelegt`: Eine Verordnung oder die Gefahrenbeurteilung sieht eine Wiederholung vor. `erforderlich`: Eine Wiederholung ist sonst erforderlich. -/
  | wiederholung (festgelegt : Bool) (erforderlich : Wertung)
  deriving DecidableEq, Repr

/-- § 14 Abs 2, Abs 3 Satz 4: Muss unterwiesen werden?
    * @key 10008910/p14/abs2/satz1
    * @key 10008910/p14/abs2/z1
    * @key 10008910/p14/abs2/z2
    * @key 10008910/p14/abs2/z3
    * @key 10008910/p14/abs2/z4
    * @key 10008910/p14/abs2/z5
    * @key 10008910/p14/abs2/z6
    * @key 10008910/p14/abs3/satz4 -/
def unterweisungNoetig : Anlass → Wertung
  | .unfall nuetzlich => nuetzlich
  | .wiederholung festgelegt erforderlich => if festgelegt then .ja else erforderlich
  | _ => .ja

/-- Wie eine Information oder Unterweisung abgelaufen ist. -/
structure Ablauf where
  inDerArbeitszeit : Bool
  /-- Zum Zeitpunkt, den der Anlass verlangt. Die Information und die erste Unterweisung: vor Aufnahme der Tätigkeit. Sonst: bei der Versetzung oder Änderung, nach dem Unfall oder zum Termin der Wiederholung. -/
  rechtzeitig : Bool
  /-- Der Arbeitnehmer kann ausreichend Deutsch. -/
  kannDeutsch : Bool
  /-- Sie war in seiner Muttersprache oder in einer anderen Sprache, die er versteht. -/
  verstaendlicheSprache : Bool
  /-- Sie war in verständlicher Form, etwa ohne unverständlichen Fachtext. -/
  verstaendlicheForm : Wertung
  /-- Sie war dem Erfahrungsstand angepasst. Das verlangt nur § 14, nicht § 12. -/
  angepasst : Wertung
  /-- Der Arbeitgeber hat sich vergewissert, dass sie verstanden wurde. -/
  verstandenGeprueft : Bool
  /-- Ein Nachweis lag vor, bevor etwas passiert ist oder kontrolliert wurde. -/
  nachweisVorhanden : Bool
  deriving DecidableEq, Repr

/-- § 12 Abs 1 Satz 3, Abs 2 Satz 1, Abs 4: Ist die Information in Ordnung? Einen Nachweis verlangt § 12 nicht. Der Inhalt ist nicht geprüft.
    * @key 10008910/p12/abs1/satz3
    * @key 10008910/p12/abs2/satz1
    * @key 10008910/p12/abs4/satz1
    * @key 10008910/p12/abs4/satz2
    * @key 10008910/p12/abs4/satz3 -/
def informationOk (a : Ablauf) : Wertung := Wertung.und (Wertung.ofBool (a.inDerArbeitszeit && a.rechtzeitig && (a.kannDeutsch || a.verstaendlicheSprache) && a.verstandenGeprueft)) a.verstaendlicheForm

/-- § 14 Abs 1 Satz 2 und 3, Abs 4, Abs 5 Satz 1: Ist die Unterweisung der Form nach in Ordnung? Sie darf auch schriftlich sein. Der Inhalt ist nicht geprüft.
    * @key 10008910/p14/abs1/satz2
    * @key 10008910/p14/abs1/satz3
    * @key 10008910/p14/abs4/satz1
    * @key 10008910/p14/abs4/satz2
    * @key 10008910/p14/abs4/satz3
    * @key 10008910/p14/abs5/satz1 -/
def unterweisungOk (a : Ablauf) : Wertung := Wertung.und (Wertung.und (informationOk a) a.angepasst) (Wertung.ofBool a.nachweisVorhanden)

/-- § 12 Abs 3 und 6: Muss jeder Einzelne informiert werden? `unmittelbareGefahr`: Er kann einer unmittelbaren erheblichen Gefahr ausgesetzt sein, dann immer und unverzüglich. `vertretung`: Es gibt eine Sicherheitsvertrauensperson oder ein Belegschaftsorgan. `vertretungInformiert`: Sie wurde informiert. `reicht`: Das genügt zur wirksamen Gefahrenverhütung.
    * @key 10008910/p12/abs3
    * @key 10008910/p12/abs6/satz1 -/
def einzelneInformieren (unmittelbareGefahr vertretung vertretungInformiert : Bool) (reicht : Wertung) : Wertung :=
  if unmittelbareGefahr then .ja else (Wertung.und (Wertung.ofBool (vertretung && vertretungInformiert)) reicht).nicht

/-- Schriftliche Unterlagen für die Beschäftigten. -/
inductive Unterlage where
  /-- Bedienungsanleitung eines Arbeitsmittels. -/
  | bedienungsanleitung
  /-- Beipacktext, Gebrauchsanweisung oder Sicherheitsdatenblatt eines Arbeitsstoffs. -/
  | sicherheitsdatenblatt
  /-- `noetig`: Sie ist zur Information erforderlich. -/
  | sonstige (noetig : Wertung)
  deriving DecidableEq, Repr

/-- § 12 Abs 5 Satz 1 und 2: Müssen die Betroffenen diese Unterlage bekommen?
    * @key 10008910/p12/abs5/satz1
    * @key 10008910/p12/abs5/satz2 -/
def unterlageGeben : Unterlage → Wertung
  | .sonstige noetig => noetig
  | _ => .ja

/-- **Neue Arbeit:** Vor dem ersten Einsatz, bei neuen Aufgaben, Maschinen, Stoffen und Verfahren muss immer unterwiesen werden. Nach einem Unfall, wenn es nützlich erscheint. -/
theorem unterweisung_vor_beginn :
    [Anlass.ersterEinsatz, .neueAufgabe, .neuesArbeitsmittel, .neuerArbeitsstoff, .neuesVerfahren, .unfall .ja, .wiederholung true .nein, .wiederholung false .ja].all (fun a => unterweisungNoetig a == .ja) = true ∧
    unterweisungNoetig (.unfall .nein) = .nein ∧ unterweisungNoetig (.unfall .offen) = .offen ∧ unterweisungNoetig (.wiederholung false .nein) = .nein := by decide

/-- **Nachweis:** Ohne Nachweis, der schon vorher da war, ist die Unterweisung nicht in Ordnung. Für die bloße Information verlangt das Gesetz keinen. -/
theorem unterweisung_nur_mit_nachweis :
    unterweisungOk ⟨true, true, true, false, .ja, .ja, true, true⟩ = .ja ∧ unterweisungOk ⟨true, true, true, false, .ja, .ja, true, false⟩ = .nein ∧ informationOk ⟨true, true, true, false, .ja, .nein, true, false⟩ = .ja := by decide

/-- **Sprache:** Wer nicht genug Deutsch kann, muss in einer Sprache unterwiesen werden, die er versteht. In der Freizeit, zu spät oder ohne Rückfrage geht es auch nicht. -/
theorem unterweisung_in_verstaendlicher_sprache :
    unterweisungOk ⟨true, true, false, false, .ja, .ja, true, true⟩ = .nein ∧ unterweisungOk ⟨true, true, false, true, .ja, .ja, true, true⟩ = .ja ∧
    unterweisungOk ⟨false, true, true, true, .ja, .ja, true, true⟩ = .nein ∧ unterweisungOk ⟨true, false, true, true, .ja, .ja, true, true⟩ = .nein ∧ unterweisungOk ⟨true, true, true, true, .ja, .ja, false, true⟩ = .nein := by decide

/-- **Verständlich auch auf Deutsch:** Ein unverständlicher Fachtext genügt niemandem. Die Unterweisung muss auch zur Erfahrung passen, etwa bei einem Lehrling. -/
theorem unterweisung_verstaendlich_und_angepasst :
    informationOk ⟨true, true, true, true, .nein, .ja, true, true⟩ = .nein ∧ unterweisungOk ⟨true, true, true, true, .nein, .ja, true, true⟩ = .nein ∧ unterweisungOk ⟨true, true, true, true, .ja, .nein, true, true⟩ = .nein ∧
    unterweisungOk ⟨true, true, true, true, .offen, .ja, true, true⟩ = .offen ∧ unterweisungOk ⟨true, true, true, true, .ja, .offen, true, true⟩ = .offen := by decide

/-- **Nur die Vertretung informieren:** Das genügt nur, wenn es eine gibt, sie informiert ist und das zum Schutz reicht. Bei unmittelbarer erheblicher Gefahr muss jeder Einzelne informiert werden. -/
theorem information_ueber_vertretung :
    einzelneInformieren false true true .ja = .nein ∧ einzelneInformieren false true false .ja = .ja ∧ einzelneInformieren false false true .ja = .ja ∧ einzelneInformieren false true true .nein = .ja ∧
    einzelneInformieren false true true .offen = .offen ∧ einzelneInformieren true true true .ja = .ja := by decide

/-- **Anleitungen:** Bedienungsanleitungen und Sicherheitsdatenblätter müssen die Betroffenen immer bekommen. -/
theorem bedienungsanleitung_immer : unterlageGeben .bedienungsanleitung = .ja ∧ unterlageGeben .sicherheitsdatenblatt = .ja ∧ unterlageGeben (.sonstige .nein) = .nein ∧ unterlageGeben (.sonstige .offen) = .offen := by decide

end AustrianLawLean.ASchG.Unterweisung
