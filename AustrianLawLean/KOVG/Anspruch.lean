import AustrianLawLean.Grundlagen.Wertung

/-!
# Versorgungsanspruch: Dienstbeschädigung, Staatsbürgerschaft, Kausalität und Vorsatz (§§ 1, 3, 4, 5 KOVG 1957)

Fassung: RIS, geltende Fassung am 14. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl. Nr. 152/1957,
Gesetzesnummer 10008166: § 1 (`NOR12094283`, seit 1. 1. 1962), § 3 (`NOR12094285`, seit 12. 7. 1957), § 4 (`NOR12107075`,
seit 1. 7. 1993), § 5 (`NOR12094287`, seit 1. 1. 1976). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS),
CC BY 4.0.

Zitate:
* **§ 1 Abs 1 KOVG:** „Wer für die Republik Österreich, die vormalige österreichisch-ungarische Monarchie oder deren
  Verbündete oder nach dem 13. März 1938 als Soldat der ehemaligen deutschen Wehrmacht militärische Dienste geleistet
  und hiedurch oder durch die vormilitärische Ausbildung eine Gesundheitsschädigung (Dienstbeschädigung) erlitten hat,
  ist versorgungsberechtigt.“
* **§ 3 Abs 1 KOVG:** „Versorgungsberechtigt sind nur österreichische Staatsbürger.“
* **§ 4 Abs 1 Satz 1 KOVG:** „Eine Gesundheitsschädigung ist als Dienstbeschädigung im Sinne des § 1 Abs. 1 anzuerkennen,
  wenn und insoweit die festgestellte Gesundheitsschädigung zumindest mit Wahrscheinlichkeit auf das schädigende Ereignis
  oder die der Dienstleistung eigentümlichen Verhältnisse ursächlich zurückzuführen ist.“
* **§ 5 Satz 1 KOVG:** „Hat der Beschädigte das schädigende Ereignis vorsätzlich herbeigeführt oder durch eine gerichtlich
  strafbare, mit Vorsatz begangene und mit mehr als einjähriger Freiheitsstrafe bedrohte Handlung veranlaßt, derentwegen er
  mit rechtskräftigem Strafurteil schuldig erkannt worden ist, so ist keine Versorgungsberechtigung gegeben.“ Die erste
  Alternative (vorsätzlich herbeigeführt) braucht kein Strafurteil; das Strafurteil gehört nur zur zweiten. Dazu Z 1 bis 4
  (Ausnahmen: Selbstmord durch die Verhältnisse der Dienstleistung, Justifizierung aus wehrpolitischen Gründen,
  Selbstbeschädigung, Gesundheitsschädigung bei Entziehung).

## Rechtsprechung

Für die Wahrscheinlichkeit in § 4 Abs 1 gibt die Abfrage `KOVG §4` (VwGH, 661 Treffer, nicht vollständig gesichtet) keinen
Rechtssatz, der die Schwelle bestimmt. Der Satz VwGH 2012/11/0001 (ECLI:AT:VWGH:2013:2012110001.X01), wonach eine
ausreichende Wahrscheinlichkeit erst besteht, wenn „erheblich mehr für als gegen“ spricht, betrifft die Vorsatztat nach
§ 1 Abs 1 VOG 1972 und wird hier **nicht** als Auslegung des § 4 KOVG verwendet; er wäre eine Analogie. Deshalb ist die
Kausalität eine Wertung (`ursaechlich`) und kein Rechenschritt.

## Befunde

* **Eine feststehende Tatsache schlägt eine offene Wertung (`feststehend_schlaegt_offen`):** Fehlt die österreichische
  Staatsbürgerschaft (§ 3 Abs 1) oder ist der Vorsatz rechtskräftig festgestellt und keine Ausnahme nach § 5 gegeben,
  ist das Ergebnis „nein“, auch wenn die Kausalität offen ist. Die Kausalität bleibt im Feld stehen und wird nicht gefragt.
* **Vorsatz schließt aus, Ausnahme hebt auf (`ausnahme_hebt_ausschluss`, `vorsatz_schlaegt_offen`):** Vorsätzliches
  Herbeiführen oder die Veranlassung mit rechtskräftigem Strafurteil schließt aus; der Ausnahmefall nach § 5 Z 1 bis 4
  kehrt das um. Ein vorsätzliches Herbeiführen ohne Strafurteil schließt also ebenfalls aus (`beispielHerbeigefuehrt`). Ob ein Ausnahmefall vorliegt, ist ein Tatsachenfeld
  (Pflichtfeld), das Modell prüft die Voraussetzungen der Z 1 bis 4 nicht selbst.
* **Ein offener Kausalitätsbefund ergibt nie „ja“ (`offen_bleibt_offen`):** Wer bei allen Tatsachen erfüllt, aber bei der
  Kausalität offen ist, hat das Ergebnis „offen“, nicht „ja“.

**Annahmen:** (1) Die Tatsachenfelder sind vollständig und ohne Voreinstellung; wer sie nicht kennt, muss sie als offene
Wertung oder als Nein angeben, das Modell rät nicht. (2) „Dienst“ fasst § 1 Abs 1 und die Gleichstellungen des § 1 Abs 2
Z 1 bis 4 zusammen, ohne sie einzeln zu prüfen.

## Nicht modelliert

* Die Gleichstellungen des § 1 Abs 2 Z 1 bis 4 (Arbeits- und Dienstleistungen, Entschädigung nach Invalidenentschädigungsgesetz,
  Wehrmachtsfürsorge, Reichsarbeitsdienst) und die Hinterbliebenen (§ 1 Abs 1 Satz 2).
* Die Feststellung der Ursachen der Gesundheitsschädigung und die Beweisregeln (§ 4 Abs 2 Glaubhaftmachung).
* § 4 Abs 3 (einmal anerkannte Gesundheitsschädigung gilt für immer) und die Tatbestände der Ausnahmen in § 5 Z 1 bis 4
  im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KOVG.Anspruch

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Tatsachen und Wertungen für den Versorgungsanspruch. Alle Felder sind Pflichtfelder, ohne Voreinstellung. -/
structure Sachverhalt where
  /-- § 1 Abs 1 und Abs 2 KOVG: militärischer Dienst oder Gleichstellung (zusammengefasst, siehe Annahme 2). -/
  dienst : Bool
  /-- § 1 Abs 1 KOVG: die Gesundheitsschädigung ist eine Dienstbeschädigung im Sinne dieses Dienstes. -/
  gesundheitsschaden : Bool
  /-- § 3 Abs 1 KOVG: österreichische Staatsbürgerschaft. -/
  staatsbuerger : Bool
  /-- § 4 Abs 1 KOVG: „zumindest mit Wahrscheinlichkeit“ ursächlich. Wertung, weil die Schwelle nicht im Gesetz steht. -/
  ursaechlich : Wertung
  /-- § 5 Satz 1 KOVG, erste Alternative: der Beschädigte hat das schädigende Ereignis vorsätzlich herbeigeführt. -/
  vorsatzHerbeigefuehrt : Bool
  /-- § 5 Satz 1 KOVG, zweite Alternative: Veranlassung durch eine vorsätzliche, mit mehr als einjähriger Freiheitsstrafe
  bedrohte Handlung, derentwegen er rechtskräftig verurteilt worden ist. -/
  vorsatzStrafurteil : Bool
  /-- § 5 Z 1 bis 4 KOVG: einer der Ausnahmefälle liegt vor (Tatsachenfeld, siehe Nicht modelliert). -/
  ausnahme : Bool

/-- § 5 Satz 1 KOVG: Eine der beiden Alternativen schließt aus, außer ein Ausnahmefall nach Z 1 bis 4 liegt vor. -/
def ausgeschlossen (s : Sachverhalt) : Bool := (s.vorsatzHerbeigefuehrt || s.vorsatzStrafurteil) && !s.ausnahme

/-- Versorgungsberechtigung (§ 1 Abs 1, § 3 Abs 1, § 4 Abs 1, § 5 KOVG).
Feststehende Ausschlüsse gehen vor: Fehlt eine Voraussetzung oder greift § 5, ist das Ergebnis „nein“;
sonst entscheidet die Kausalität. -/
def anspruch (s : Sachverhalt) : Wertung :=
  if !s.dienst || !s.gesundheitsschaden || !s.staatsbuerger then .nein
  else if ausgeschlossen s then .nein
  else s.ursaechlich

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Ein Beispiel, das alle Voraussetzungen erfüllt, mit festgestellter Kausalität. -/
def beispielErfuellt : Sachverhalt :=
  { dienst := true, gesundheitsschaden := true, staatsbuerger := true, ursaechlich := .ja,
    vorsatzHerbeigefuehrt := false, vorsatzStrafurteil := false, ausnahme := false }

/-- Ein Beispiel mit Veranlassung durch Vorsatz und rechtskräftiger Verurteilung, ohne Ausnahme. -/
def beispielVorsatz : Sachverhalt :=
  { beispielErfuellt with vorsatzStrafurteil := true }

/-- Ein Beispiel mit vorsätzlichem Herbeiführen ohne Strafurteil (erste Alternative), ohne Ausnahme. -/
def beispielHerbeigefuehrt : Sachverhalt :=
  { beispielErfuellt with vorsatzHerbeigefuehrt := true }

/-- Die Ausnahme nach § 5 Z 1 bis 4 (Selbstmord durch die Dienstverhältnisse) hebt den Ausschluss auf. -/
def beispielAusnahme : Sachverhalt :=
  { beispielVorsatz with ausnahme := true }

theorem beispiele :
    anspruch beispielErfuellt = .ja ∧ anspruch beispielVorsatz = .nein ∧ anspruch beispielAusnahme = .ja ∧
    anspruch beispielHerbeigefuehrt = .nein := by decide

/-! ## Befunde als Sätze -/

/-- Feststehende Tatsache schlägt offene Kausalität: ohne Staatsbürgerschaft ist das Ergebnis „nein“, auch wenn die
Kausalität offen ist. -/
theorem feststehend_schlaegt_offen :
    anspruch { beispielErfuellt with staatsbuerger := false, ursaechlich := .offen } = .nein := by decide

/-- Die Ausnahme nach § 5 hebt den Vorsatzausschluss auf: mit Ausnahme bleibt die Wertung der Kausalität maßgeblich. -/
theorem ausnahme_hebt_ausschluss (s : Sachverhalt) (h : s.ausnahme = true) : ausgeschlossen s = false := by
  simp [ausgeschlossen, h]

/-- Ausweisen (Entfaltung der Definition `ausgeschlossen`): Ein Ausschluss nach § 5 setzt eine der beiden Alternativen voraus. -/
theorem ausschluss_braucht_vorsatz (s : Sachverhalt) (h : ausgeschlossen s = true) :
    s.vorsatzHerbeigefuehrt = true ∨ s.vorsatzStrafurteil = true := by
  simp only [ausgeschlossen, Bool.and_eq_true, Bool.or_eq_true] at h
  exact h.1

/-- Vorsatz schlägt offene Kausalität: Liegt ein Ausschluss nach § 5 ohne Ausnahme vor, ist das Ergebnis „nein“, auch
wenn die Kausalität offen ist. -/
theorem vorsatz_schlaegt_offen :
    anspruch { beispielVorsatz with ursaechlich := .offen } = .nein ∧
    anspruch { beispielHerbeigefuehrt with ursaechlich := .offen } = .nein := by decide

/-- Offene Kausalität ergibt nie „ja“, wenn die übrigen Voraussetzungen erfüllt sind und kein Ausschluss vorliegt. -/
theorem offen_bleibt_offen (s : Sachverhalt) (h1 : s.dienst = true) (h2 : s.gesundheitsschaden = true)
    (h3 : s.staatsbuerger = true) (h4 : ausgeschlossen s = false) (h5 : s.ursaechlich = .offen) :
    anspruch s = .offen := by
  unfold anspruch
  simp [h1, h2, h3, h4, h5]

end AustrianLawLean.KOVG.Anspruch
