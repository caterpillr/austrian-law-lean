import AustrianLawLean.AStG.Anwendungsbereich

/-!
# Alternative-Streitbeilegung-Gesetz (AStG): Informationspflichten des Unternehmers und Verwaltungsstrafe

Quelle: RIS, Alternative-Streitbeilegung-Gesetz (AStG), BGBl. I Nr. 105/2015, Gesetzesnummer 20009242, Fassung vom
13. Dezember 2026, CC BY 4.0. §§ 19 und 29 gelten in dieser Form seit 14. August 2015 und sind seit 9. Jänner 2016 anzuwenden
(§ 31 Abs 1, `NOR40202323`).

**§ 19 AStG** (`NOR40173800`): Abs 1: „Ein Unternehmer hat die Verbraucher über die AS-Stelle oder die AS-Stellen in Kenntnis zu
setzen, von der oder denen er erfasst wird, sofern er sich verpflichtet oder verpflichtet ist, diese Stellen zur Beilegung von
Streitigkeiten mit Verbrauchern einzuschalten. Diese Information hat Angaben zur Website-Adresse der betreffenden AS-Stelle oder
AS-Stellen zu enthalten.“ Abs 2: „Die in Abs. 1 genannten Informationen hat der Unternehmer, sofern vorhanden, auf seiner Website
und gegebenenfalls in den allgemeinen Geschäftsbedingungen in klarer, verständlicher und leicht zugänglicher Weise anzuführen.“
Abs 3: „Können der Unternehmer und der Verbraucher in einer Streitigkeit keine Einigung erzielen, so hat der Unternehmer den
Verbraucher auf Papier oder einem anderen dauerhaften Datenträger auf die für ihn zuständige AS-Stelle oder zuständigen AS-Stellen
hinzuweisen. Der Unternehmer hat zugleich anzugeben, ob er an einem Verfahren teilnehmen wird.“

**§ 29 AStG** (`NOR40173810`): „Nimmt ein Unternehmer in die gemäß § 19 oder Artikel 14 Abs. 1 und 2 der Verordnung (EU)
Nr. 524/2013 gebotenen Informationen falsche Angaben auf oder erfüllt er die Informationspflichten gemäß § 19 oder Artikel 14
Abs. 1 und 2 der Verordnung (EU) Nr. 524/2013 nicht oder nicht vollständig, begeht er eine Verwaltungsübertretung und ist mit einer
Geldstrafe bis zu 750 Euro zu bestrafen.“

## Was das Modul rechnet (Lesarten)

* **Pflichten (Lesart der Aufteilung):** Abs 1 trifft den Unternehmer, der sich verpflichtet hat oder verpflichtet ist, AS-Stellen
  einzuschalten (`eingebunden`); Abs 2 knüpft mit „Die in Abs. 1 genannten Informationen“ an dieselbe Lage an; Abs 3 gilt bei jeder
  Streitigkeit ohne Einigung, auch wenn Abs 1 nicht greift (der Wortlaut des Abs 3 nennt keine Einschränkung).
* **Abs 2:** „sofern vorhanden“ bezieht das Modell auf die Website; „gegebenenfalls in den allgemeinen Geschäftsbedingungen“ auf die
  Verwendung allgemeiner Geschäftsbedingungen. Die Anforderung „in klarer, verständlicher und leicht zugänglicher Weise“ ist ein unbestimmter Rechtsbegriff und
  deshalb eine `Wertung` mit der Voreinstellung `offen`.
* **Verstoß gegen § 19 (Tatbestand des § 29):** `verstossW` ist `ja`, wenn das AStG anwendbar ist (§ 1, `Anwendungsbereich`) und eine
  Pflicht verletzt ist oder falsche Angaben in den gebotenen Informationen stehen; `nein`, wenn das Gesetz nicht anwendbar ist oder
  alle Pflichten erfüllt sind; sonst `offen`. `nein` heißt nur, dass der Tatbestand des § 29 nach diesen Tatsachen nicht erfüllt
  ist; ob eine Verwaltungsübertretung vorliegt, hängt zusätzlich von Verschulden und Verfolgung ab (§ 5 VStG), die das Modell
  nicht prüft.
* **Strafrahmen:** Geldstrafe „bis zu 750 Euro“, also einschließlich 750 Euro (`hoechststrafeCent`, in ganzen Cent).

## Rechtsprechung

Nicht gefunden (Abfragen: siehe `AStG/Anwendungsbereich.lean`, Abschnitt Rechtsprechung). Keine Entscheidung zu §§ 19 oder 29 AStG.

## Befunde

* **Ohne Anwendungsbereich kein Verstoß (`verstoss_feststehend`):** Ist das AStG nach § 1 nicht anwendbar (Voraussetzung fehlt oder
  Ausnahme), ist `verstossW` für jede Lage `nein`, auch bei offener Wertung zur Darstellung.
* **Wann das Ergebnis offen bleibt (`verstoss_offen_gdw`):** Nur in zwei Lagen: Der Anwendungsbereich ist offen und ein Verstoß
  steht fest oder könnte an der Darstellung hängen, oder das Gesetz ist anwendbar, kein Verstoß steht fest, die Darstellung ist gefragt (`darstellungGefragt`) und
  offen; die Wertung wirkt monoton (`verstoss_monoton`). In allen anderen Lagen steht das
  Ergebnis fest (Beispiele `verstoss_beispiele`).
* **Höchststrafe 750 Euro, beidseitig (`geldstrafe_grenze`).**

## Nicht modelliert

* Die Informationspflicht nach Art 14 Abs 1 und 2 der Verordnung (EU) Nr. 524/2013 (Link zur OS-Plattform, E-Mail-Adresse) im
  Tatbestand des § 29.
* Verschulden, Verfolgungsverjährung, Konkurrenz mehrerer Übertretungen und die Zuständigkeit der Behörde (VStG).
* Der Inhalt der Information im Einzelnen: ob die genannte AS-Stelle die für den Streit zuständige ist (§ 4; `Anwendungsbereich.zustaendige`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AStG.Informationspflicht

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.AStG.Anwendungsbereich

/-- Die Tatsachen zu den Informationspflichten eines Unternehmers. Alle Tatsachen sind Pflichtfelder; die Wertung `darstellungKlar`
    (in klarer, verständlicher und leicht zugänglicher Weise, Abs 2) hat die Voreinstellung `offen`. -/
structure Lage where
  /-- Anwendungsbereich nach § 1 (`Anwendungsbereich.pruefen`). -/
  anwendung : Ergebnis
  /-- Der Unternehmer hat sich verpflichtet oder ist verpflichtet, AS-Stellen einzuschalten (Abs 1). -/
  eingebunden : Bool
  /-- Die Verbraucher sind über die AS-Stelle(n) informiert, samt Website-Adresse (Abs 1). -/
  stelleMitWebsiteAngegeben : Bool
  /-- Der Unternehmer hat eine Website (Abs 2, „sofern vorhanden“). -/
  hatWebsite : Bool
  /-- Die Information steht auf der Website (Abs 2). -/
  aufWebsite : Bool
  /-- Der Unternehmer verwendet allgemeine Geschäftsbedingungen (Abs 2, „gegebenenfalls“). -/
  hatAgb : Bool
  /-- Die Information steht in den allgemeinen Geschäftsbedingungen (Abs 2). -/
  inAgb : Bool
  /-- Darstellung „in klarer, verständlicher und leicht zugänglicher Weise“ (Abs 2, Wertung). -/
  darstellungKlar : Wertung := .offen
  /-- Die Streitigkeit wurde nicht beigelegt: keine Einigung (Abs 3). -/
  keineEinigung : Bool
  /-- Der Verbraucher wurde auf Papier oder einem anderen dauerhaften Datenträger auf die zuständige(n) AS-Stelle(n) hingewiesen
      (Abs 3 Satz 1). -/
  hinweisInForm : Bool
  /-- Der Unternehmer hat zugleich angegeben, ob er teilnehmen wird (Abs 3 Satz 2). -/
  teilnahmeAngegeben : Bool
  /-- Die gebotenen Informationen enthalten falsche Angaben (§ 29). -/
  falscheAngaben : Bool

/-- Eine feststehende Pflichtverletzung: Abs 1 (Information samt Website-Adresse fehlt), Abs 2 (nicht auf der vorhandenen Website
    oder nicht in den allgemeinen Geschäftsbedingungen), Abs 3 (kein Hinweis in der Form oder keine Angabe zur Teilnahme) oder
    falsche Angaben in den gebotenen Informationen (§ 29). -/
def festerVerstoss (l : Lage) : Bool :=
  (l.eingebunden && !l.stelleMitWebsiteAngegeben) ||
  (l.eingebunden && ((l.hatWebsite && !l.aufWebsite) || (l.hatAgb && !l.inAgb))) ||
  (l.keineEinigung && (!l.hinweisInForm || !l.teilnahmeAngegeben)) ||
  (l.falscheAngaben && (l.eingebunden || l.keineEinigung))

/-- **§ 19 Abs 2 AStG:** Die Anforderung „in klarer, verständlicher und leicht zugänglicher Weise“ greift nur beim eingebundenen
    Unternehmer (Abs 1) und nur, wenn er eine Website hat („sofern vorhanden“) oder allgemeine Geschäftsbedingungen verwendet
    („gegebenenfalls“). -/
def darstellungGefragt (l : Lage) : Bool := l.eingebunden && (l.hatWebsite || l.hatAgb)

/-- **§ 19 und § 29 AStG:** Ist der Tatbestand des § 29 erfüllt? `ja`: das AStG ist anwendbar und eine Pflicht ist verletzt;
    `nein`: nicht anwendbar oder alle Pflichten erfüllt; `offen`: nur die Wertung zur Darstellung (Abs 2) oder der Anwendungsbereich
    ist offen. Verschulden und Verfolgung sind nicht geprüft. -/
def verstossW (l : Lage) : Wertung :=
  und (match l.anwendung with
        | .anwendbar => .ja
        | .offen => .offen
        | _ => .nein)
    (oder (ofBool (festerVerstoss l))
      (if darstellungGefragt l then nicht l.darstellungKlar else .nein))

/-- **§ 29 AStG:** Höchstbetrag der Geldstrafe in ganzen Cent (750 Euro). -/
def hoechststrafeCent : Nat := 75000

/-- **§ 29 AStG:** „Geldstrafe bis zu 750 Euro“ einschließlich der Grenze. -/
def geldstrafeZulaessig (cent : Nat) : Bool := cent ≤ hoechststrafeCent

/-- **Satz (ohne Anwendungsbereich kein Verstoß):** Ist das AStG nach § 1 nicht anwendbar, ist der Tatbestand für jede Lage
    nicht erfüllt, auch bei offener Wertung zur Darstellung. -/
theorem verstoss_feststehend (l : Lage) (h : l.anwendung = .voraussetzungFehlt ∨ ∃ g, l.anwendung = .ausgenommen g) :
    verstossW l = .nein := by
  rcases h with h | ⟨g, h⟩ <;> simp [verstossW, h, und]

/-- **Satz (Monotonie):** Entscheidet man die Wertung zur Darstellung, verfeinert sich das Ergebnis. -/
theorem verstoss_monoton (l : Lage) :
    Monoton (fun w : Wertung => verstossW { l with darstellungKlar := w }) := by
  intro w w' h
  unfold verstossW
  apply Wertung.und_mono (Wertung.verfeinert_refl _)
  apply Wertung.oder_mono (Wertung.verfeinert_refl _)
  show Wertung.Verfeinert _ _
  dsimp only
  have e : ∀ v, darstellungGefragt { l with darstellungKlar := v } = darstellungGefragt l := fun _ => rfl
  simp only [e]
  split
  · exact Wertung.nicht_mono h
  · exact Wertung.verfeinert_refl _

/-- **Satz (offen genau dann, wenn …):** `verstossW` ist genau dann offen, wenn (a) der Anwendungsbereich offen ist und entweder
    eine Pflicht feststehend verletzt ist oder die Darstellung gefragt ist (`darstellungGefragt`: eingebunden, mit Website oder allgemeinen Geschäftsbedingungen) und nicht als klar feststeht, oder
    (b) das AStG anwendbar ist, keine Pflicht feststehend verletzt ist, die Darstellung gefragt ist und offen ist. Sonst steht das Ergebnis fest. -/
theorem verstoss_offen_gdw (l : Lage) :
    verstossW l = .offen ↔
      ((l.anwendung = .offen ∧ (festerVerstoss l = true ∨ (darstellungGefragt l = true ∧ l.darstellungKlar ≠ .ja))) ∨
        (l.anwendung = .anwendbar ∧ festerVerstoss l = false ∧ darstellungGefragt l = true ∧ l.darstellungKlar = .offen)) := by
  unfold verstossW
  cases ha : l.anwendung <;> cases hf : festerVerstoss l <;> cases he : darstellungGefragt l <;>
    cases hd : l.darstellungKlar <;> simp [und, oder, nicht, ofBool]

/-- **Satz (Höchststrafe beidseitig):** 750 Euro sind zulässig, ein Cent mehr nicht. -/
theorem geldstrafe_grenze : geldstrafeZulaessig 75000 = true ∧ geldstrafeZulaessig 75001 = false := by decide

/-! ## Beispiele -/

/-- Ein Unternehmer, der alles erfüllt: eingebunden, Website, AGB, Hinweis, Teilnahmeangabe, Darstellung klar. -/
def beispielKorrekt : Lage :=
  { anwendung := .anwendbar, eingebunden := true, stelleMitWebsiteAngegeben := true, hatWebsite := true, aufWebsite := true,
    hatAgb := true, inAgb := true, darstellungKlar := .ja, keineEinigung := true, hinweisInForm := true,
    teilnahmeAngegeben := true, falscheAngaben := false }

/-- Alle Ausgänge von `verstossW`: erfüllt (`nein`), jede Pflichtverletzung einzeln (`ja`), nicht anwendbar (`nein`), Darstellung offen
    (`offen`), Darstellung nicht klar (`ja`). -/
theorem verstoss_beispiele :
    verstossW beispielKorrekt = .nein ∧
    verstossW { beispielKorrekt with stelleMitWebsiteAngegeben := false } = .ja ∧
    verstossW { beispielKorrekt with aufWebsite := false } = .ja ∧
    verstossW { beispielKorrekt with inAgb := false } = .ja ∧
    verstossW { beispielKorrekt with hinweisInForm := false } = .ja ∧
    verstossW { beispielKorrekt with teilnahmeAngegeben := false } = .ja ∧
    verstossW { beispielKorrekt with falscheAngaben := true } = .ja ∧
    verstossW { beispielKorrekt with darstellungKlar := .nein } = .ja ∧
    verstossW { beispielKorrekt with darstellungKlar := .offen } = .offen ∧
    verstossW { beispielKorrekt with anwendung := .voraussetzungFehlt, aufWebsite := false } = .nein ∧
    verstossW { beispielKorrekt with anwendung := .offen } = .nein ∧
    verstossW { beispielKorrekt with anwendung := .offen, aufWebsite := false } = .offen := by decide

/-- Ein eingebundener Unternehmer, der Abs 1 erfüllt hat, ohne Website und ohne allgemeine Geschäftsbedingungen. -/
def beispielOhneSeiten : Lage :=
  { beispielKorrekt with hatWebsite := false, aufWebsite := false, hatAgb := false, inAgb := false }

/-- Abs 2 greift nur mit Website oder allgemeinen Geschäftsbedingungen: Ein eingebundener Unternehmer ohne beides, der Abs 1
    erfüllt hat, verletzt auch bei nicht klarer Darstellung nichts (`nein`, auch bei offener Wertung); mit Website ist die
    Darstellung gefragt (`ja`). -/
theorem darstellung_nur_mit_website_oder_agb :
    verstossW { beispielOhneSeiten with darstellungKlar := .nein } = .nein ∧
    verstossW { beispielOhneSeiten with darstellungKlar := .offen } = .nein ∧
    verstossW { beispielKorrekt with hatAgb := false, inAgb := false, darstellungKlar := .nein } = .ja := by decide

/-- Ein Unternehmer ohne Website und ohne allgemeine Geschäftsbedingungen, der nicht eingebunden ist, die Streitigkeit aber
    nicht beilegen konnte und weder hingewiesen noch seine Teilnahme angegeben hat. -/
def beispielNichtEingebunden : Lage :=
  { beispielKorrekt with eingebunden := false, hatWebsite := false, hatAgb := false, hinweisInForm := false,
                         teilnahmeAngegeben := false }

/-- Abs 3 gilt ohne Abs 1: Ohne Einigung muss auch der nicht eingebundene Unternehmer hinweisen (`ja`); wurde die Streitigkeit
    einvernehmlich beigelegt, verletzt er nichts (`nein`). Bei offenem Anwendungsbereich und feststehendem Verstoß bleibt es offen. -/
theorem abs3_ohne_abs1 :
    verstossW beispielNichtEingebunden = .ja ∧
    verstossW { beispielNichtEingebunden with keineEinigung := false } = .nein ∧
    verstossW { beispielNichtEingebunden with anwendung := .offen } = .offen := by decide

end AustrianLawLean.AStG.Informationspflicht
