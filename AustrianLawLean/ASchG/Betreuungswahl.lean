import AustrianLawLean.ASchG.Praeventivdienste
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kleine Betriebe: Präventionszentrum oder Unternehmermodell (§§ 78, 78a, 78b ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 78 (`NOR40079668`), § 78a (`NOR40245747`), § 78b (`NOR12116698`).

* **Drei Wege bis 50 Beschäftigte in der Arbeitsstätte:** Der Betrieb bestellt Fachleute, er nimmt das Präventionszentrum der Unfallversicherung (meist AUVA) in Anspruch, oder der Chef übernimmt die Sicherheitstechnik selbst (Unternehmermodell).
* **Präventionszentrum:** nur, wenn der Arbeitgeber insgesamt höchstens 250 Beschäftigte hat und keine eigenen Fachleute.
* **Unternehmermodell:** bis 50 Beschäftigte insgesamt mit der vollen Ausbildung als Sicherheitsfachkraft, bis 25 mit einem Kurs von mindestens 72 Einheiten und einer Weiterbildung spätestens alle drei Jahre. Es ersetzt nur die Sicherheitsfachkraft. Den Arbeitsmediziner braucht der Betrieb trotzdem.
* **Mitreden:** Der Betrieb muss die Sicherheitsvertrauenspersonen und den Betriebsrat vorher informieren und sich mit ihnen beraten. Gibt es beide nicht, sind es alle Beschäftigten.
* **Direkt fragen:** Nutzt der Betrieb ein Präventionszentrum, dürfen sich auch die Vertreter der Beschäftigten dorthin wenden. Gibt es keine, darf es jeder Beschäftigte. Das Zentrum muss vertraulich behandeln, von wem die Anfrage kommt.
* **Seit wann:** § 78 gilt in dieser Fassung seit 12. August 2006, § 78a seit 1. Juli 2022, § 78b seit 1. Jänner 1999. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §78`, `§78a` und `§78b`. Einen Treffer gibt es nur beim VwGH zu § 78a.

* **VwGH 18. 8. 2015, 2013/08/0121:** Das ASchG schreibt nicht vor, ob die Unfallversicherung mit den Arbeitsmedizinern des Präventionszentrums einen Dienstvertrag, einen freien Dienstvertrag oder einen Werkvertrag abschließt.

## Zweifel

* **Was das Präventionszentrum kostet:** steht nicht in diesen Paragrafen.
* **Zwei Zahlen:** Die 50 gelten für die einzelne Arbeitsstätte (mit den Sonderregeln in § 77a Abs 5), die 250, 50 und 25 für alle Beschäftigten des Arbeitgebers zusammen. Wer zwei Filialen mit je 30 Leuten hat, kann das Präventionszentrum nutzen, das Unternehmermodell aber nicht.
* **Anerkannter Ersatz für den Kurs:** Die Unfallversicherung kann andere Ausbildungen „als gänzlichen oder teilweisen Ersatz“ anerkennen. Ob danach trotzdem alle drei Jahre eine Weiterbildung nötig ist, sagt § 78b Abs 4 nicht klar, das Ergebnis ist nach drei Jahren `offen`.
* **Weiterbildung am freien Tag versäumt:** Ob sich das Ende der drei Jahre verschiebt, wenn es auf einen freien Tag fällt, ist nicht geregelt. Die Tage bis zum nächsten Werktag sind `offen`.

## Nicht modelliert

* @nicht-modelliert 10008910/p78a/abs1/satz2: Ausstattung der Präventionszentren.
* @nicht-modelliert 10008910/p78a/abs1/satz3: Beauftragung externer Fachleute durch die Unfallversicherung.
* @nicht-modelliert 10008910/p78a/abs2/satz1: Zentren müssen Verlangen so bald wie möglich, bei Gefahr im Verzug unverzüglich nachkommen.
* @nicht-modelliert 10008910/p78a/abs4: sinngemäße Geltung anderer Bestimmungen.
* @nicht-modelliert 10008910/p78a/abs6: Daten der Arbeitsinspektorate für die Unfallversicherung.
* @nicht-modelliert 10008910/p78a/abs7: Daten der Unfallversicherung für das Ministerium.
* @nicht-modelliert 10008910/p78a/abs8: Daten über beauftragte externe Fachleute.
* @nicht-modelliert 10008910/p78b/abs2/satz1: Kenntnisse, Einleitung.
* @nicht-modelliert 10008910/p78b/abs2/z1: Inhalt der Kenntnisse.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 78 bis 78b ASchG: Präventionszentrum, Unternehmermodell, Kurs und Weiterbildung, Rechte der Beschäftigten | `zentrum_bis_250`, `unternehmermodell_nur_sicherheitstechnik`, `kurs_alle_drei_jahre_auffrischen`, `direkt_beim_zentrum_fragen`

namespace AustrianLawLean.ASchG.Betreuungswahl

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Kenntnisse des Arbeitgebers für das Unternehmermodell. -/
inductive Kenntnisse where
  | keine
  /-- § 78b Abs 1 Z 1: Zeugnis über die Fachausbildung als Sicherheitsfachkraft (§ 74). -/
  | fachausbildung
  /-- § 78b Abs 1 Z 2: Bescheinigung über ausreichende Kenntnisse für diese Arbeitsstätte, zum fraglichen Tag geprüft mit `bescheinigungGilt`. -/
  | bescheinigung (gilt : Wertung)
  deriving DecidableEq, Repr

/-- Ein Arbeitgeber und die Arbeitsstätte, um die es geht. -/
structure Betrieb where
  staette : Praeventivdienste.Staette
  /-- Alle Beschäftigten des Arbeitgebers in allen Arbeitsstätten zusammen. -/
  gesamt : Nat
  /-- Fachkundiges Personal, das eigene Sicherheitsfachkraft sein kann (§ 73 Abs 1 Z 1). -/
  eigeneSicherheitsfachkraft : Bool
  /-- Fachkundiges Personal, das eigener Arbeitsmediziner sein kann (§ 79 Abs 1 Z 1). -/
  eigenerArbeitsmediziner : Bool
  /-- Das Präventionszentrum hat die Betreuung abgelehnt (§ 78a Abs 2). -/
  zentrumLehntAb : Bool
  /-- Zweimal rechtskräftig bestraft nach § 130 Abs 1 Z 27b. -/
  zweimalBestraft : Bool
  kenntnisse : Kenntnisse := .keine
  deriving DecidableEq, Repr

/-- Betreuung durch wen (§ 78 Abs 1 und 2). -/
inductive Form where
  /-- Bestellte Sicherheitsfachkraft oder bestellter Arbeitsmediziner. -/
  | bestellung
  | praeventionszentrum
  | unternehmermodell
  deriving DecidableEq, Repr

/-- § 78b Abs 1: Darf der Arbeitgeber die Aufgaben der Sicherheitsfachkraft nach seinen Kenntnissen selbst übernehmen?
    * @key 10008910/p78b/abs1 -/
def kannSelbst (b : Betrieb) : Wertung :=
  match b.kenntnisse with
  | .keine => .nein
  | .fachausbildung => ofBool (b.gesamt ≤ 50)
  | .bescheinigung gilt => und (ofBool (b.gesamt ≤ 25)) gilt

/-- § 78 Abs 1 und 3: Darf der Betrieb die sicherheitstechnische Betreuung so regeln?
    * @key 10008910/p78/abs1 -/
def sicherheitstechnik (b : Betrieb) : Form → Wertung
  | .bestellung => .ja
  | .praeventionszentrum => ofBool (Praeventivdienste.bisZu50 b.staette && b.gesamt ≤ 250 && !b.eigeneSicherheitsfachkraft && !b.zentrumLehntAb)
  | .unternehmermodell => und (ofBool (Praeventivdienste.bisZu50 b.staette && !b.zweimalBestraft)) (kannSelbst b)

/-- § 78 Abs 2 und 3: Darf der Betrieb die arbeitsmedizinische Betreuung so regeln? Ein Unternehmermodell gibt es dafür nicht.
    * @key 10008910/p78/abs2
    * @key 10008910/p78/abs3 -/
def arbeitsmedizin (b : Betrieb) : Form → Wertung
  | .bestellung => .ja
  | .praeventionszentrum => ofBool (Praeventivdienste.bisZu50 b.staette && b.gesamt ≤ 250 && !b.eigenerArbeitsmediziner && !b.zentrumLehntAb)
  | .unternehmermodell => .nein

/-- § 78b Abs 3 und 4: Grundlage der Bescheinigung. -/
inductive Ausbildung where
  /-- Kurs mit so vielen Unterrichtseinheiten zu 50 Minuten. -/
  | kurs (einheiten : Nat)
  /-- Andere Ausbildung, von der Unfallversicherung ganz als Ersatz anerkannt und mit bestandener Prüfung (Abs 4). -/
  | anerkannterErsatz
  deriving DecidableEq, Repr

/-- § 78b Abs 3 Z 2: letzter Tag für die nächste Weiterbildung, ohne Verschiebung bei einem freien Tag. `letzte`: Abschluss des Kurses oder der letzten Weiterbildung mit mindestens 14 Einheiten. -/
def weiterbildungBis (letzte : Datum) : Datum := letzte.plusJahre 3

/-- § 78b Abs 2 Z 2, Abs 3 und 4: Trägt die Bescheinigung über ausreichende Kenntnisse an diesem Tag noch? `letzte` wie bei `weiterbildungBis`.
    * @key 10008910/p78b/abs2/z2
    * @key 10008910/p78b/abs3
    * @key 10008910/p78b/abs4 -/
def bescheinigungGilt (a : Ausbildung) (letzte tag : Datum) : Wertung :=
  let frisch := MaterielleFrist.inFristVerschiebungOffen Fristende.argKalender (weiterbildungBis letzte) tag
  match a with
  | .kurs einheiten => und (ofBool (72 ≤ einheiten)) frisch
  | .anerkannterErsatz => oder frisch .offen

/-- § 78b Abs 3 Z 2: Zählt diese Weiterbildung? -/
def weiterbildungZaehlt (einheiten : Nat) : Bool := decide (14 ≤ einheiten)

/-- Vertretung der Beschäftigten in der Arbeitsstätte. -/
structure Vertretung where
  sicherheitsvertrauensperson : Bool
  /-- Betriebsrat oder anderes Belegschaftsorgan. -/
  betriebsrat : Bool
  deriving DecidableEq, Repr

/-- Wer betroffen ist. -/
inductive Person where
  | sicherheitsvertrauensperson
  | betriebsrat
  | beschaeftigter
  deriving DecidableEq, Repr

/-- § 78 Abs 4 und § 78a Abs 3: Wer zählt? Die Vertreter, und nur wenn es gar keine gibt, alle Beschäftigten. -/
def beteiligt (v : Vertretung) : Person → Bool
  | .sicherheitsvertrauensperson => v.sicherheitsvertrauensperson
  | .betriebsrat => v.betriebsrat
  | .beschaeftigter => !v.sicherheitsvertrauensperson && !v.betriebsrat

/-- § 78 Abs 4: Muss der Arbeitgeber diese Person vorher informieren und sich mit ihr beraten?
    * @key 10008910/p78/abs4 -/
def vorherBeraten (f : Form) (v : Vertretung) (p : Person) : Wertung :=
  match f with
  | .praeventionszentrum | .unternehmermodell => ofBool (beteiligt v p)
  | .bestellung => .offen

/-- § 78a Abs 3 Satz 1: Darf diese Person direkt bei der Unfallversicherung Auskunft, Beratung und nötigenfalls eine Begehung verlangen? Das Recht besteht, wenn der Betrieb ein Präventionszentrum in Anspruch nimmt, sonst sagt der Absatz nichts.
    * @key 10008910/p78a/abs3/satz1 -/
def darfDirektFragen (nutztZentrum : Bool) (v : Vertretung) (p : Person) : Wertung :=
  if nutztZentrum && beteiligt v p then .ja else .offen

/-- § 78a Abs 3 Satz 2: Darf das Zentrum dem Arbeitgeber sagen, von wem das Verlangen kam?
    * @key 10008910/p78a/abs3/satz2 -/
def zentrumDarfNameNennen : Bool := false

/-- § 78a Abs 2 Satz 2: Darf das Zentrum die Betreuung aus diesem Grund ablehnen? `unterlagenGegeben`: Der Arbeitgeber hat die nötigen Informationen und Unterlagen gegeben.
    * @key 10008910/p78a/abs2/satz2 -/
def zentrumDarfAblehnen (unterlagenGegeben : Bool) : Wertung := if unterlagenGegeben then .offen else .ja

/-- § 78a Abs 2 Satz 3: letzter Tag, um das Arbeitsinspektorat von der Ablehnung zu verständigen, ohne Verschiebung bei einem freien Tag.
    * @key 10008910/p78a/abs2/satz3 -/
def ablehnungMeldenBis (ablehnung : Datum) : Datum := ablehnung.plusTage 14

/-- Was mit den schriftlichen Vorschlägen des Zentrums nach einer Begehung geschieht. -/
inductive Weitergabe where
  | anVertreter
  /-- Zur Einsicht für die Beschäftigten auflegen. -/
  | auflegen
  deriving DecidableEq, Repr

/-- § 78a Abs 5: Was muss der Arbeitgeber mit den Vorschlägen tun? Ohne Sicherheitsvertrauensperson muss er sie auflegen, auch wenn es einen Betriebsrat gibt.
    * @key 10008910/p78a/abs5 -/
def vorschlaegeWeitergeben (v : Vertretung) : Weitergabe → Bool
  | .anVertreter => v.sicherheitsvertrauensperson || v.betriebsrat
  | .auflegen => !v.sicherheitsvertrauensperson

/-- Ein Betrieb mit einer Arbeitsstätte und so vielen Beschäftigten. -/
def einBetrieb (n : Nat) (k : Kenntnisse := .keine) : Betrieb := { staette := { regelmaessig := n }, gesamt := n, eigeneSicherheitsfachkraft := false, eigenerArbeitsmediziner := false, zentrumLehntAb := false, zweimalBestraft := false, kenntnisse := k }

/-- **Präventionszentrum:** Es steht Betrieben mit bis zu 50 Beschäftigten je Arbeitsstätte und höchstens 250 insgesamt offen. Bei 51 in der Arbeitsstätte oder 251 insgesamt nicht mehr. -/
theorem zentrum_bis_250 :
    sicherheitstechnik (einBetrieb 50) .praeventionszentrum = .ja ∧ arbeitsmedizin (einBetrieb 50) .praeventionszentrum = .ja ∧ sicherheitstechnik (einBetrieb 51) .praeventionszentrum = .nein ∧ arbeitsmedizin (einBetrieb 51) .praeventionszentrum = .nein ∧
    sicherheitstechnik { einBetrieb 30 with gesamt := 250 } .praeventionszentrum = .ja ∧ sicherheitstechnik { einBetrieb 30 with gesamt := 251 } .praeventionszentrum = .nein ∧ arbeitsmedizin { einBetrieb 30 with gesamt := 250 } .praeventionszentrum = .ja ∧ arbeitsmedizin { einBetrieb 30 with gesamt := 251 } .praeventionszentrum = .nein := by decide

/-- **Eigene Fachleute oder Absage:** Wer selbst fachkundiges Personal hat, muss es einsetzen. Jede Betreuung wird für sich beurteilt. Hat das Zentrum abgelehnt, muss der Betrieb Fachleute bestellen oder, bei der Sicherheitstechnik, das Unternehmermodell wählen. -/
theorem zentrum_nicht_mit_eigenen_fachleuten :
    sicherheitstechnik { einBetrieb 20 with eigeneSicherheitsfachkraft := true } .praeventionszentrum = .nein ∧ arbeitsmedizin { einBetrieb 20 with eigeneSicherheitsfachkraft := true } .praeventionszentrum = .ja ∧ arbeitsmedizin { einBetrieb 20 with eigenerArbeitsmediziner := true } .praeventionszentrum = .nein ∧ sicherheitstechnik { einBetrieb 20 with eigenerArbeitsmediziner := true } .praeventionszentrum = .ja ∧
    sicherheitstechnik { einBetrieb 20 with zentrumLehntAb := true } .praeventionszentrum = .nein ∧ arbeitsmedizin { einBetrieb 20 with zentrumLehntAb := true } .praeventionszentrum = .nein ∧ sicherheitstechnik { einBetrieb 20 .fachausbildung with zentrumLehntAb := true } .unternehmermodell = .ja ∧
    sicherheitstechnik (einBetrieb 80) .bestellung = .ja ∧ arbeitsmedizin (einBetrieb 80) .bestellung = .ja := by decide

/-- **Der Chef macht es selbst:** Mit dem Kurs geht das bis 25 Beschäftigte, mit der vollen Ausbildung als Sicherheitsfachkraft bis 50. Den Arbeitsmediziner ersetzt er nie. -/
theorem unternehmermodell_nur_sicherheitstechnik :
    sicherheitstechnik (einBetrieb 25 (.bescheinigung .ja)) .unternehmermodell = .ja ∧ sicherheitstechnik (einBetrieb 26 (.bescheinigung .ja)) .unternehmermodell = .nein ∧ sicherheitstechnik (einBetrieb 50 .fachausbildung) .unternehmermodell = .ja ∧ sicherheitstechnik (einBetrieb 10) .unternehmermodell = .nein ∧
    sicherheitstechnik { einBetrieb 30 .fachausbildung with gesamt := 51 } .unternehmermodell = .nein ∧ sicherheitstechnik (einBetrieb 10 (.bescheinigung .nein)) .unternehmermodell = .nein ∧ sicherheitstechnik (einBetrieb 10 (.bescheinigung .offen)) .unternehmermodell = .offen ∧ arbeitsmedizin (einBetrieb 10 .fachausbildung) .unternehmermodell = .nein := by decide

/-- **Zweimal bestraft:** Dann ist Schluss mit dem Unternehmermodell. -/
theorem unternehmermodell_nach_zwei_strafen_vorbei :
    sicherheitstechnik { einBetrieb 10 .fachausbildung with zweimalBestraft := true } .unternehmermodell = .nein ∧ sicherheitstechnik { einBetrieb 10 with zweimalBestraft := true } .praeventionszentrum = .ja := by decide

/-- **Kurs auffrischen:** Wer den Kurs am 1. März 2024 abgeschlossen hat, braucht bis 1. März 2027 eine Weiterbildung mit mindestens 14 Einheiten. Ein Kurs mit weniger als 72 Einheiten genügt nicht. -/
theorem kurs_alle_drei_jahre_auffrischen :
    weiterbildungBis ⟨2024, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ bescheinigungGilt (.kurs 72) ⟨2024, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ bescheinigungGilt (.kurs 72) ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧ bescheinigungGilt (.kurs 71) ⟨2024, 3, 1⟩ ⟨2025, 3, 1⟩ = .nein ∧
    weiterbildungZaehlt 14 = true ∧ weiterbildungZaehlt 13 = false ∧ bescheinigungGilt .anerkannterErsatz ⟨2024, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ bescheinigungGilt .anerkannterErsatz ⟨2024, 3, 1⟩ ⟨2028, 3, 1⟩ = .offen := by decide +kernel

/-- **Ende am Sonntag:** Die drei Jahre vom 7. März 2024 enden am Sonntag, 7. März 2027. Am Montag ist es offen, am Dienstag zu spät. -/
theorem weiterbildung_ende_am_sonntag :
    bescheinigungGilt (.kurs 72) ⟨2024, 3, 7⟩ ⟨2027, 3, 7⟩ = .ja ∧ bescheinigungGilt (.kurs 72) ⟨2024, 3, 7⟩ ⟨2027, 3, 8⟩ = .offen ∧ bescheinigungGilt (.kurs 72) ⟨2024, 3, 7⟩ ⟨2027, 3, 9⟩ = .nein := by decide +kernel

/-- **Vorher beraten:** Will der Betrieb ein Präventionszentrum nutzen oder die Aufgaben selbst übernehmen, muss er die Vertreter informieren. Gibt es keine, sind es alle Beschäftigten. -/
theorem vorher_mit_beschaeftigten_beraten :
    vorherBeraten .unternehmermodell ⟨false, false⟩ .beschaeftigter = .ja ∧ vorherBeraten .praeventionszentrum ⟨true, false⟩ .beschaeftigter = .nein ∧ vorherBeraten .praeventionszentrum ⟨false, true⟩ .beschaeftigter = .nein ∧ vorherBeraten .praeventionszentrum ⟨true, false⟩ .sicherheitsvertrauensperson = .ja ∧
    vorherBeraten .praeventionszentrum ⟨false, true⟩ .betriebsrat = .ja ∧ vorherBeraten .bestellung ⟨false, false⟩ .beschaeftigter = .offen := by decide

/-- **Direkt fragen:** In einem Betrieb ohne Betriebsrat und ohne Sicherheitsvertrauensperson, der das Zentrum nutzt, darf jeder Beschäftigte dort anrufen. Wer es war, erfährt der Chef nicht vom Zentrum. -/
theorem direkt_beim_zentrum_fragen :
    darfDirektFragen true ⟨false, false⟩ .beschaeftigter = .ja ∧ darfDirektFragen true ⟨true, false⟩ .sicherheitsvertrauensperson = .ja ∧ darfDirektFragen true ⟨true, false⟩ .beschaeftigter = .offen ∧ darfDirektFragen false ⟨false, false⟩ .beschaeftigter = .offen ∧ zentrumDarfNameNennen = false := by decide

/-- **Absage des Zentrums:** Es darf ablehnen, wenn der Betrieb die nötigen Unterlagen nicht gibt. Dann erfährt es binnen zwei Wochen das Arbeitsinspektorat. -/
theorem absage_erfaehrt_arbeitsinspektorat :
    zentrumDarfAblehnen false = .ja ∧ zentrumDarfAblehnen true = .offen ∧ ablehnungMeldenBis ⟨2027, 3, 1⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

/-- **Vorschläge nach der Begehung:** Sie gehen an Betriebsrat und Sicherheitsvertrauenspersonen. Ohne Sicherheitsvertrauensperson muss sie der Betrieb zur Einsicht auflegen. -/
theorem vorschlaege_einsehbar :
    vorschlaegeWeitergeben ⟨false, false⟩ .auflegen = true ∧ vorschlaegeWeitergeben ⟨false, true⟩ .auflegen = true ∧ vorschlaegeWeitergeben ⟨false, true⟩ .anVertreter = true ∧ vorschlaegeWeitergeben ⟨true, false⟩ .auflegen = false ∧ vorschlaegeWeitergeben ⟨true, false⟩ .anVertreter = true ∧ vorschlaegeWeitergeben ⟨false, false⟩ .anVertreter = false := by decide

end AustrianLawLean.ASchG.Betreuungswahl
