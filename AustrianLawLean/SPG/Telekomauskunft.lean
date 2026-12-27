import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wann erfährt die Polizei, wem mein Handy gehört und wo es ist? (§ 53 Abs 3a, 3b, 3c SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 53 (`NOR40271546`) in Kraft ab 30. September 2025.

* **Name und Adresse zu einer Nummer:** Das darf die Polizei für jede Aufgabe nach dem Sicherheitspolizeigesetz abfragen, wenn es dafür erforderlich ist.
* **IP-Adresse:** Nur bei konkreter Gefahr für einen Menschen, einem gefährlichen Angriff oder einer kriminellen Verbindung.
* **Standort des Handys:** Nur wenn jetzt Leben, Gesundheit oder Freiheit eines Menschen in Gefahr ist.
* **Inhalte:** Gespräche und Nachrichten gibt es nach dieser Bestimmung nicht.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach § 53 SPG.

* **VfGH B1031/11** (Dokumentnummer `JFR_09879371_11B01031_01`), zur Fassung 2008: Die Auskunft über eine IP-Adresse und ihren Inhaber verletzt das Fernmeldegeheimnis nicht. Dieses schützt »den Inhalt einer auf diesem Weg weitergegebenen Nachricht«. »Geheime Überwachung des Internetverkehrs oder Zugang zu einer Nachricht aus einem geschlossenen Internetforum« ist nicht gestattet.
* **VwGH 2011/17/0293** (Dokumentnummer `JWR_2011170293_20130424X03`): Auskunft geben müssen nicht nur Telefonanbieter. Damit »sind auch die Diensteanbieter hinsichtlich eines Chatrooms erfasst«.
* **VfGH G47/2012 ua** (Dokumentnummer `JFR_20140627_12G00047_01`): Die Vorratsdatenspeicherung war verfassungswidrig, auch soweit das SPG den Zugriff darauf erlaubte. Aufgehoben wurde sie wegen »unverhältnismäßigen Eingriffs in das Recht auf Datenschutz«.

## Befunde

* **Für die Ortung schreibt § 53 keinen Gerichtsbeschluss vor** (`spg_standort`): Die Polizei entscheidet selbst und trägt die Verantwortung dafür. Bei Gefahr für einen Vermissten geht es so schneller.
* **Der Betreiber prüft nicht, er antwortet** (`spg_telekom_pflichten`): Er muss die Auskunft unverzüglich geben. Bei der Ortung bekommt er spätestens nach 24 Stunden eine schriftliche Dokumentation.
* **Kosten nur bei der Ortung** (`spg_telekom_pflichten`): Einen Ersatz nennt das Gesetz nur für Standortdaten.
* **Kriminelle Verbindung** (`spg_telekom_auskunft`): Sie genügt bei der IP-Adresse, aber nicht bei der Frage, welcher Anschluss jemanden angerufen hat.

## Auslegung

* **Inhalte:** Das Modell antwortet `nein`, weil § 53 sie nicht aufzählt. Wann Gerichte eine Überwachung bewilligen, steht in der StPO.
* **24 Stunden:** Das ist die äußerste Grenze. Schon vorher muss die Dokumentation unverzüglich kommen; wann das der Fall ist, bleibt eine Wertung.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Alle Bestimmungen zusammen gelten so seit 30. September 2025; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* Die Verständigung des Rechtsschutzbeauftragten (§ 91c SPG; siehe `SPG.Rechtsschutzbeauftragter`) und des Betroffenen.
* Die Höhe des Kostenersatzes nach der Überwachungskostenverordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 53 Abs 3a, 3b, 3c SPG; VfGH B1031/11, G47/2012; VwGH 2011/17/0293 | `spg_telekom_auskunft`, `spg_telekom_diensteanbieter`, `spg_standort`, `spg_telekom_pflichten`

namespace AustrianLawLean.SPG.Telekomauskunft

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Wofür die Polizei die Auskunft braucht. -/
inductive Anlass where
  /-- Erste allgemeine Hilfeleistung. `konkreteGefahr`: für Leben, Gesundheit oder Freiheit eines Menschen. -/
  | hilfeleistung (konkreteGefahr : Wertung)
  | gefaehrlicherAngriff
  | kriminelleVerbindung
  /-- Eine andere Aufgabe nach dem SPG. -/
  | andereAufgabe
  /-- Keine Aufgabe nach dem SPG, zum Beispiel eine Verwaltungsstrafe nach einem anderen Gesetz. -/
  | keineAufgabe
  deriving DecidableEq, Repr

inductive Auskunft where
  /-- Name, Anschrift, Nummer und Ähnliches. -/
  | stammdaten
  /-- IP-Adresse zu einer bestimmten Nachricht und Zeitpunkt der Übermittlung. -/
  | ipZuNachricht
  /-- Name und Anschrift zu einer IP-Adresse und einem Zeitpunkt. -/
  | personZuIp
  /-- Wer einen bestimmten Anschluss in einem bestimmten Zeitraum angerufen hat. -/
  | anruferZuGespraech
  /-- Was gesprochen oder geschrieben wurde. -/
  | inhalt
  deriving DecidableEq, Repr

/-- § 53 Abs 3a: Darf die Polizei diese Auskunft verlangen? `noetig`: bei Stammdaten und Anruf erforderlich, bei IP-Adressen eine wesentliche Voraussetzung für die Abwehr.
    * @key p53/abs3a/z1
    * @key p53/abs3a/z2/satz1
    * @key p53/abs3a/z2/lita
    * @key p53/abs3a/z2/litb
    * @key p53/abs3a/z2/litc
    * @key p53/abs3a/z3/satz1
    * @key p53/abs3a/z3/lita
    * @key p53/abs3a/z3/litb
    * @key p53/abs3a/z3/litc
    * @key p53/abs3a/z4 -/
def darfVerlangen (noetig : Wertung) : Auskunft → Anlass → Wertung
  | .inhalt, _ | _, .keineAufgabe => nein
  | .stammdaten, _ => noetig
  | .ipZuNachricht, .hilfeleistung g | .personZuIp, .hilfeleistung g => und g noetig
  | .ipZuNachricht, .gefaehrlicherAngriff | .personZuIp, .gefaehrlicherAngriff => noetig
  | .ipZuNachricht, .kriminelleVerbindung | .personZuIp, .kriminelleVerbindung => noetig
  | .anruferZuGespraech, .hilfeleistung _ | .anruferZuGespraech, .gefaehrlicherAngriff => noetig
  | _, _ => nein

inductive Anbieter where
  /-- Betreiber öffentlicher Telekommunikationsdienste, zum Beispiel ein Mobilfunker. -/
  | telekom
  /-- Sonstiger Diensteanbieter nach dem E-Commerce-Gesetz, zum Beispiel ein Forum oder ein Onlineshop. -/
  | onlinedienst
  | andere
  deriving DecidableEq, Repr

/-- § 53 Abs 3a und 3b: Von wem darf die Polizei Auskunft verlangen? Den Standort nennt das Gesetz nur beim Telekombetreiber.
    * @key p53/abs3a/satz1 -/
def Anbieter.auskunftspflichtig : Anbieter → (standort : Bool) → Bool
  | .telekom, _ => true
  | .onlinedienst, standort => !standort
  | .andere, _ => false

/-- Wessen Gerät geortet werden soll. -/
inductive Geraet where
  | desGefaehrders
  | desGefaehrdeten
  /-- Von Menschen, die den Gefährdeten begleiten. -/
  | derBegleitung
  | vonAnderen
  deriving DecidableEq, Repr

/-- § 53 Abs 3b: Darf die Polizei das Gerät orten, über den Betreiber oder mit eigenen technischen Mitteln? `tatsachen`: Bestimmte Tatsachen lassen die Gefahr annehmen. `gegenwaertigeGefahr`: für Leben, Gesundheit oder Freiheit eines Menschen, jetzt.
    * @key p53/abs3b -/
def darfOrten (tatsachen gegenwaertigeGefahr : Wertung) : Geraet → Wertung
  | .vonAnderen => nein
  | _ => und tatsachen gegenwaertigeGefahr

inductive Traeger where
  | sicherheitsbehoerde
  | betreiber
  deriving DecidableEq, Repr

/-- Was nach der Anfrage gilt. -/
structure Folgen where
  /-- Wer für die Zulässigkeit der Anfrage verantwortlich ist. -/
  verantwortlich : Traeger
  /-- Der Betreiber muss unverzüglich antworten. -/
  sofortAntworten : Bool
  kostenersatz : Bool
  /-- Spätestens nach so vielen Stunden bekommt der Betreiber eine schriftliche Dokumentation. -/
  dokumentationStunden : Option Nat
  deriving DecidableEq, Repr

/-- § 53 Abs 3c.
    * @key p53/abs3c/satz1
    * @key p53/abs3c/satz2
    * @key p53/abs3c/satz3 -/
def folgen (standort : Bool) : Folgen := ⟨.sicherheitsbehoerde, true, standort, if standort then some 24 else none⟩

/-- Befund: Welche Auskunft bei welchem Anlass. -/
theorem spg_telekom_auskunft :
    darfVerlangen ja .stammdaten .andereAufgabe = ja ∧ darfVerlangen nein .stammdaten .andereAufgabe = nein ∧ darfVerlangen ja .stammdaten .keineAufgabe = nein ∧
    darfVerlangen ja .stammdaten .kriminelleVerbindung = ja ∧ darfVerlangen ja .stammdaten .gefaehrlicherAngriff = ja ∧ darfVerlangen ja .stammdaten (.hilfeleistung nein) = ja ∧
    darfVerlangen ja .ipZuNachricht (.hilfeleistung ja) = ja ∧ darfVerlangen ja .ipZuNachricht (.hilfeleistung nein) = nein ∧ darfVerlangen ja .ipZuNachricht .gefaehrlicherAngriff = ja ∧
    darfVerlangen ja .ipZuNachricht .kriminelleVerbindung = ja ∧ darfVerlangen ja .ipZuNachricht .andereAufgabe = nein ∧
    darfVerlangen ja .personZuIp (.hilfeleistung ja) = ja ∧ darfVerlangen ja .personZuIp (.hilfeleistung nein) = nein ∧ darfVerlangen ja .personZuIp .gefaehrlicherAngriff = ja ∧
    darfVerlangen ja .personZuIp .kriminelleVerbindung = ja ∧ darfVerlangen offen .personZuIp .gefaehrlicherAngriff = offen ∧ darfVerlangen ja .personZuIp .andereAufgabe = nein ∧
    darfVerlangen ja .anruferZuGespraech .kriminelleVerbindung = nein ∧ darfVerlangen ja .anruferZuGespraech .gefaehrlicherAngriff = ja ∧ darfVerlangen ja .anruferZuGespraech (.hilfeleistung nein) = ja ∧
    darfVerlangen ja .anruferZuGespraech .andereAufgabe = nein ∧ darfVerlangen ja .inhalt .gefaehrlicherAngriff = nein := by
  decide

/-- Nummern und IP-Adressen: auch von Onlinediensten; den Standort nur vom Telekombetreiber. -/
theorem spg_telekom_diensteanbieter :
    Anbieter.telekom.auskunftspflichtig true = true ∧ Anbieter.telekom.auskunftspflichtig false = true ∧ Anbieter.onlinedienst.auskunftspflichtig false = true ∧
    Anbieter.onlinedienst.auskunftspflichtig true = false ∧ Anbieter.andere.auskunftspflichtig false = false := by
  decide

/-- Befund: Orten darf die Polizei nur bei gegenwärtiger Gefahr für einen Menschen, und nur Geräte von Gefährder, Gefährdetem und Begleitung. -/
theorem spg_standort :
    darfOrten ja ja .desGefaehrdeten = ja ∧ darfOrten ja ja .desGefaehrders = ja ∧ darfOrten ja ja .derBegleitung = ja ∧ darfOrten ja ja .vonAnderen = nein ∧
    darfOrten ja nein .desGefaehrdeten = nein ∧ darfOrten nein ja .desGefaehrdeten = nein ∧ darfOrten ja offen .desGefaehrdeten = offen := by
  decide

/-- Befund: Verantwortlich ist immer die Behörde; Kostenersatz und Dokumentation binnen 24 Stunden nennt das Gesetz nur bei der Ortung. -/
theorem spg_telekom_pflichten :
    folgen true = ⟨.sicherheitsbehoerde, true, true, some 24⟩ ∧ folgen false = ⟨.sicherheitsbehoerde, true, false, none⟩ := by
  decide

end AustrianLawLean.SPG.Telekomauskunft
