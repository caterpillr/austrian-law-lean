import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.Ausgang
import AustrianLawLean.StGB.VorbeugendeMassnahmen

/-!
# Vollzug der vorbeugenden Maßnahmen: Rechte, Unterbrechung, Entlassungsvollzug (§§ 164 bis 166, 168, 169, 171 und 177 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 164 (`NOR40250232`), § 165 (`NOR12028328`), § 166 (`NOR40114296`), § 168 (`NOR12028332`), § 169 (`NOR12037165`), § 171 (`NOR12028335`), § 177 (`NOR12028341`). Frühere Fassungen: § 164 `NOR12028327` (bis 28. Februar 2023), § 166 `NOR40106146` (18. Juni bis 31. Dezember 2009).

§ 165 Abs 1 Z 1 Satz 4 spricht in alten Worten von der ‚geistigen oder seelischen Abartigkeit‘; das Modell verwendet dafür eine neutrale Eingabe.

Zitate:
* **§ 164 StVG:**
  * § 164 Abs 1 Satz 1: „Die strafrechtliche Unterbringung in einem forensisch-therapeutischen Zentrum soll die Untergebrachten davon abhalten, unter dem maßgeblichen Einfluss ihrer schwerwiegenden und nachhaltigen psychischen Störung mit Strafe bedrohte Handlungen zu begehen.“
  * § 164 Abs 1 Satz 2: „Die Unterbringung soll den Zustand der Untergebrachten soweit bessern, daß von ihnen die Begehung mit Strafe bedrohter Handlungen nicht mehr zu erwarten ist, und den Untergebrachten zu einer rechtschaffenen und den Erfordernissen des Gemeinschaftslebens angepaßten Lebenseinstellung verhelfen.“
  * § 164 Abs 2: „Soweit die Zeit der Anhaltung auf die zugleich mit ihrer Anordnung ausgesprochene Strafe anzurechnen ist (§ 24 Abs. 1 des Strafgesetzbuches), soll der Vollzug auch den Unwert des der Verurteilung zugrunde liegenden Verhaltens aufzeigen.“
* **§ 165 StVG:**
  * § 165 Abs 1 Satz 1: „Für den Vollzug der Unterbringung nach § 21 Abs. 1 des Strafgesetzbuches gelten folgende besondere Bestimmungen:“
  * § 165 Abs 1 Z 1 Satz 1: „Die Untergebrachten sind unter Berücksichtigung ihres Zustandes zur Erreichung der Vollzugszwecke (§ 164) und zur Aufrechterhaltung der Sicherheit und Ordnung in den Anstalten so zu behandeln, wie es den Grundsätzen und anerkannten Methoden der Psychiatrie, Psychologie und Pädagogik entspricht.“
  * § 165 Abs 1 Z 1 Satz 2: „Rechte der Untergebrachten, die den in den §§ 20 bis 129 den Strafgefangenen eingeräumten Rechten entsprechen, dürfen dabei nur insoweit beschränkt werden, als dies zur Erreichung der vorgenannten Zwecke unerläßlich ist.“
  * § 165 Abs 1 Z 1 Satz 3: „Die Rechte der Untergebrachten, die den in den §§ 119 bis 122 den Strafgefangenen eingeräumten Rechten entsprechen, sowie die Menschenwürde der Untergebrachten dürfen nicht beeinträchtigt werden.“
  * § 165 Abs 1 Z 1 Satz 4: „Beschwerden, von denen es offensichtlich ist, daß ihre Erhebung ausschließlich auf die geistige oder seelische Abartigkeit des Untergebrachten und nicht auf eine Beeinträchtigung seiner Rechte zurückzuführen ist, sind jedoch ohne förmliches Verfahren zurückzulegen.“
  * § 165 Abs 1 Z 2: „Die Z. 1 gilt dem Sinne nach auch für allgemein oder im Einzelfall getroffene Anordnungen hinsichtlich der Pflichten der Untergebrachten sowie hinsichtlich der Maßnahmen gegenüber Untergebrachten, die Handlungen begangen haben, die bei einem Strafgefangenen als Ordnungswidrigkeiten anzusehen wären; solche Maßnahmen dürfen außerdem den Untergebrachten in ihrer Gesamtauswirkung keiner ungünstigeren Behandlung unterwerfen, als dies bei einem Strafgefangenen zulässig wäre.“
  * § 165 Abs 2: „Soweit sich aus Abs. 1 nichts anderes ergibt, gelten auch für den Vollzug der Unterbringung nach § 21 Abs. 1 des Strafgesetzbuches die Bestimmungen des § 166.“
* **§ 166 StVG:**
  * § 166 Satz 1: „Für den Vollzug der Unterbringung nach § 21 Abs. 2 des Strafgesetzbuches gelten folgende besondere Bestimmungen:“
  * § 166 Z 1 Satz 1: „Die Untergebrachten sind zur Erreichung der Vollzugszwecke (§ 164) entsprechend ihrem Zustand ärztlich, insbesondere psychiatrisch, psychotherapeutisch, psychohygienisch und erzieherisch zu betreuen.“
  * § 166 Z 1 Satz 2: „Soweit danach Abweichungen von den Bestimmungen über den Vollzug der Unterbringung (§ 167) erforderlich sind, hat der Anstaltsleiter diese Abweichungen im Rahmen des § 165 Abs. 1 Z 1 und 2 anzuordnen.“
  * § 166 Z 2 Satz 1: „Eine Unterbrechung der Unterbringung darf nur gewährt werden, wenn anzunehmen ist, daß der Untergebrachte während der Zeit der Unterbrechung keine gerichtlich strafbare Handlung begehen wird.“
  * § 166 Z 2 Satz 2: „Im übrigen gilt hiefür § 99 dem Sinne nach mit folgenden Maßgaben:“
  * § 166 Z 2 lit a: „Eine Unterbrechung im Sinne des § 99 Abs. 1 Z 1 ist zulässig, sobald die voraussichtlich noch zu verbüßende Strafzeit drei Jahre nicht übersteigen würde, eine Unterbrechung im Sinne des § 99 Abs. 1 Z 2, sobald diese Strafzeit ein Jahr nicht übersteigen würde.“
  * § 166 Z 2 lit b Satz 1: „Eine Unterbrechung darf auch gewährt werden, soweit dies zur Behandlung des Zustandes des Untergebrachten (Z 1) oder zur Vorbereitung auf das Leben in Freiheit notwendig oder zweckmäßig erscheint.“
  * § 166 Z 2 lit b Satz 2: „In diesem Fall darf das zeitliche Ausmaß der Unterbrechung bis zu einem Monat betragen.“
  * § 166 Z 2 lit b Satz 3: „Über eine Unterbrechung von mehr als vierzehn Tagen entscheidet das Vollzugsgericht.“
* **§ 168 StVG:**
  * § 168 Abs 1: „Die Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher soll die Untergebrachten je nach ihrem Zustand vom Mißbrauch berauschender Mittel oder Suchtmittel entwöhnen, den Untergebrachten zu einer rechtschaffenen und den Erfordernissen des Gemeinschaftslebens angepaßten Lebenseinstellung verhelfen und sie davon abhalten, schädlichen Neigungen nachzugehen.“
  * § 168 Abs 2: „Soweit die Zeit der Anhaltung auf die zugleich mit ihrer Anordnung ausgesprochene Strafe anzurechnen ist (§ 24 Abs. 1 des Strafgesetzbuches), soll der Vollzug auch den Unwert des der Verurteilung zugrunde liegenden Verhaltens aufzeigen.“
* **§ 169 StVG:**
  * § 169 Satz 1: „Für die Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher gelten folgende besondere Bestimmungen:“
  * § 169 Z 1: „Die Untergebrachten sind zur Erreichung der Vollzugszwecke (§ 168) einer Entwöhnungsbehandlung zu unterziehen und entsprechend ihrem Zustand ärztlich, insbesondere psychotherapeutisch, psychohygienisch und erzieherisch zu betreuen.“
  * § 169 Z 2: „Für Unterbrechungen der Unterbringung gilt § 166 Z 2 entsprechend.“
  * § 169 Z 3: „Wird ein Untergebrachter nicht voraussichtlich bedingt entlassen, so hat der Entlassungsvollzug drei Monate vor dem Ablauf der Anhaltezeit (§ 25 Abs. 1 des Strafgesetzbuches) zu beginnen.“
* **§ 171 StVG:**
  * § 171: „Die Unterbringung in einer Anstalt für gefährliche Rückfallstäter soll die Untergebrachten davon abhalten, schädlichen Neigungen nachzugehen, und ihnen zu einer rechtschaffenen und den Erfordernissen des Gemeinschaftslebens angepaßten Lebenseinstellung verhelfen.“
* **§ 177 StVG:**
  * § 177: „Wird ein Untergebrachter nicht voraussichtlich bedingt entlassen, so hat der Entlassungsvollzug sechs Monate vor dem Ablauf der Anhaltezeit (§ 25 Abs. 1 des Strafgesetzbuches) zu beginnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS, Justiz): § 164 1 Treffer, § 165 1 Treffer, § 166 3 Treffer, § 168, § 169, § 171 und § 177 je 0 Treffer. VwGH: Entscheidungen zur Betreuung und Unterbrechung sind nur auszugsweise gelesen.
* **§ 166 Z 2, OGH RS0133672 (14Os52/21k, im Volltext gelesen):** Im Maßnahmenvollzug nach § 21 Abs 1 StGB kommt eine Unterbrechung nach lit a nicht in Betracht, weil keine Strafe verhängt wird; eine nach lit b ist nicht von vornherein ausgeschlossen.
* **§ 166, OGH RS0131336:** Während der Unterbrechung ist der Untergebrachte nicht im Maßnahmenvollzug, dieser wirkt aber fort (nicht gerechnet).
* **§§ 166, 99, OGH RS0108630:** Zeiten einer nicht widerrufenen Unterbrechung sind keine Zeiten der Anhaltung (zum Krankenversicherungsrecht; nicht gerechnet).
* **§ 164, OGH RS0084138:** zum Hilflosenzuschuss bei Unterbringung nach § 21 Abs 1 StGB (alte Fassung; nicht gerechnet).
* **§ 166 Z 1, VwGH 2009/06/0245 (Rechtssatz, mit Hinweis auf 2005/06/0029):** Der Untergebrachte »hat ein subjektivöffentliches Recht auf eine entsprechende Behandlung«; die Behandlung muss aber nicht in jeder Justizanstalt gleich möglich sein.
* **§ 166 Z 2, VwGH 2010/06/0080 (23. September 2010, Entscheidungstext, kein Rechtssatz, im Volltext gelesen):** Der Antrag, eine Einrichtung außerhalb der Anstalt ohne Bewachung zu besuchen, ist ein Antrag auf Unterbrechung im Sinne des § 99 StVG; die Prognose nach Satz 1 (keine strafbare Handlung) trug hier auch die Ablehnung nach lit b (nicht gerechnet).

## Spannungen

Keine.

## Befunde

* **Rechte, die nie beschränkt werden (`stvgRechteNie`):** Beschwerderechte (§§ 119 bis 122) und Menschenwürde; andere Rechte nur, wenn unerlässlich.
* **Unterbrechung ohne Strafe (`stvgUnterbrechungOhneStrafe`):** Nach § 21 Abs 1 StGB gibt es nur die Unterbrechung nach lit b.
* **Vierzehn Tage (`stvgUnterbrechungGericht`):** Bis vierzehn Tage entscheidet der Anstaltsleiter, darüber das Vollzugsgericht.
* **Entlassungsvollzug (`stvgEntlassungsvollzugBeginn`):** drei Monate (Entwöhnung) oder sechs Monate (Rückfall) vor dem Ablauf der Anhaltezeit, für das forensisch-therapeutische Zentrum regeln die Bestimmungen nichts.

**Annahmen:** ‚Im übrigen gilt hiefür § 99 dem Sinne nach‘ (§ 166 Z 2 Satz 2) gilt für alle Unterbrechungen. Lit a ersetzt die Grenzen der Restzeit für Z 1 und Z 2; lit b ist ein weiterer Grund mit eigener Höchstdauer (ein Monat). Die Anforderungen des § 99, die beide nicht anders regeln (keine besondere Gefährlichkeit, gesicherte Unterkunft und Unterhalt), rechnet das Modell auch bei lit b (Lesart). Die Überführung nach § 99 Abs 1 Z 3 hat keine Grenze der Restzeit und ist auch ohne Strafe (§ 21 Abs 1 StGB) gerechnet, weil lit a nur Z 1 und Z 2 betrifft (Lesart, ‚dem Sinne nach‘). Das Modell rechnet Z 1 bis 3 wie in `StVG.Ausgang`. Die Anhaltezeit zählt ab dem Beginn der Unterbringung in Monaten. ‚Soll‘-Sätze (§§ 164 Abs 2, 168 Abs 2) gibt das Modell als angeordnet aus; sie sind Sollvorschriften, keine durchsetzbaren Ansprüche. Vor dem 1. Jänner 2010 (Unterbrechung und Rechte) gibt das Modul keine Antwort.

## Nicht modelliert

* @nicht-modelliert p164/abs1/satz1: Zweck der Unterbringung (Programmsatz)
* @nicht-modelliert p164/abs1/satz2: Zweck der Unterbringung (Programmsatz)
* @nicht-modelliert p165/abs1/satz1: Einleitungssatz
* @nicht-modelliert p165/abs1/z1/satz1: Behandlungsstandard der Psychiatrie, Psychologie und Pädagogik ohne eigene Rechtsfolge
* @nicht-modelliert p166/t1/satz1: Einleitungssatz
* @nicht-modelliert p166/z1/satz1: Betreuungsauftrag ohne Voraussetzung
* @nicht-modelliert p168/abs1: Zweck der Unterbringung (Programmsatz)
* @nicht-modelliert p169/t1/satz1: Einleitungssatz
* @nicht-modelliert p169/z1: Behandlungs- und Betreuungsauftrag ohne Voraussetzung
* @nicht-modelliert p171/t1: Zweck der Unterbringung (Programmsatz)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 164 bis 166, 168, 169, 171, 177 StVG (Rechte im Maßnahmenvollzug, Unterbrechung, Entlassungsvollzug), OGH RS0133672 | `stvgRechteNie`, `stvgUnterbrechungOhneStrafe`, `stvgEntlassungsvollzugBeginn`

namespace AustrianLawLean.StVG.MassnahmenVollzug

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.VorbeugendeMassnahmen (Massnahme)
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)
open AustrianLawLean.StVG.Ausgang (Anlass Ergebnis)
open AustrianLawLean.StVG.Strafzeit (Vollzug)

/-- Frühester gelesener Stand des § 166 und damit der Regeln dieses Moduls. -/
def standP166 : Datum := ⟨2010, 1, 1⟩

/-! ## § 164 Abs 2 und § 168 Abs 2 -/

/-- §§ 164 Abs 2 und 168 Abs 2 (‚soll‘): Soweit die Anhaltung auf die zugleich ausgesprochene Strafe anzurechnen ist, soll der Vollzug auch den Unwert des Verhaltens aufzeigen.
@key p164/abs2
@key p168/abs2 -/
def unwertAufzeigen (tag : Datum) (m : Massnahme) (aufStrafeAnzurechnen : Wertung) : Option Folge :=
  if !seit standP166 tag then none
  else some (match m with
    | .forensisch | .entwoehnung => Folge.angeordnet aufStrafeAnzurechnen
    | .rueckfall => .nichtGeregelt)

/-! ## § 165 und § 166 Z 1: Rechte -/

/-- Die Rechte, um die es in § 165 geht. -/
inductive Recht where
  /-- Entsprechend den §§ 119 bis 122 (Ansuchen, Beschwerde, Rechtsmittel). -/
  | beschwerderecht
  /-- Menschenwürde. -/
  | menschenwuerde
  /-- Andere Rechte, die den in den §§ 20 bis 129 Strafgefangenen eingeräumten entsprechen. -/
  | anderesNachP20bis129
  /-- Ein Recht außerhalb dieses Kreises. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 165 Abs 1 Z 1 Satz 2 und 3 und Z 2 (Anordnungen über Pflichten und Maßnahmen für Handlungen, die bei Strafgefangenen Ordnungswidrigkeiten wären): Ist die Beschränkung zulässig?
    `ordnungsartig`: Maßnahme wegen eines solchen Verhaltens; `unguenstigerAlsBeiStrafgefangenen`: in der Gesamtauswirkung ungünstiger.
@key p165/abs1/z1/satz2
@key p165/abs1/z1/satz3
@key p165/abs1/z2 -/
def beschraenkung (tag : Datum) (r : Recht) (unerlaesslich : Wertung) (ordnungsartig : Bool) (unguenstigerAlsBeiStrafgefangenen : Wertung) : Option Folge :=
  if !seit standP166 tag then none
  else
    let grund : Folge := match r with
      | .beschwerderecht | .menschenwuerde => .ausgeschlossen
      | .anderesNachP20bis129 => Folge.nurWenn unerlaesslich
      | .anderes => .nichtGeregelt
    some (if !ordnungsartig then grund
      else match grund, unguenstigerAlsBeiStrafgefangenen with
        | .ausgeschlossen, _ => .ausgeschlossen
        | _, .ja => .ausgeschlossen
        | _, .offen => .offen
        | g, .nein => g)

/-- § 165 Abs 1 Z 1 Satz 4: Ohne förmliches Verfahren zurückzulegen sind nur Beschwerden, bei denen offensichtlich ist, dass sie ausschließlich auf den Zustand zurückgehen und nicht auf eine Beeinträchtigung von Rechten.
@key p165/abs1/z1/satz4 -/
def beschwerdeZuruecklegen (tag : Datum) (offensichtlich ausschliesslichAusZustand : Wertung) : Option Folge :=
  if !seit standP166 tag then none
  else some (Folge.angeordnet (Wertung.und offensichtlich ausschliesslichAusZustand))

/-- § 166 Z 1 Satz 2: Sind wegen der Betreuung Abweichungen von den Vollzugsregeln (§ 167) erforderlich, hat der Anstaltsleiter sie im Rahmen des § 165 Abs 1 Z 1 und 2 anzuordnen. `imRahmen`: das Ergebnis der Beschränkungsprüfung.
@key p166/z1/satz2 -/
def abweichungAnordnen (tag : Datum) (erforderlich : Wertung) (imRahmen : Folge) : Option Folge :=
  if !seit standP166 tag then none
  else some (match erforderlich, imRahmen with
    | _, .ausgeschlossen => .ausgeschlossen
    | .nein, _ => .nichtGeregelt
    | .offen, _ => .offen
    | .ja, .offen => .offen
    | .ja, _ => .besteht)

/-! ## § 166 Z 2 (mit § 165 Abs 2 und § 169 Z 2): Unterbrechung -/

/-- Art der Unterbringung. -/
inductive Unterbringung where
  /-- Nach § 21 Abs 1 StGB (ohne Strafe). -/
  | forensischOhneStrafe
  /-- Nach § 21 Abs 2 StGB. -/
  | forensischNebenStrafe
  /-- Entwöhnungsbedürftige (§ 169 Z 2 verweist auf § 166 Z 2). -/
  | entwoehnung
  deriving DecidableEq, Repr

/-- § 166 Z 2 Satz 1 und 2 mit lit a und § 99 Abs 1: Unterbrechung wie nach § 99 Abs 1, am Tag `tag`. Voraussetzung ist die Annahme, dass keine gerichtlich strafbare Handlung begangen wird. Ohne Strafe (§ 21 Abs 1 StGB) gibt es lit a, also Z 1 und Z 2, nicht (RS0133672); die Überführung (Z 3) ist davon nicht betroffen. `none` vor dem 1. Jänner 2010 und, wo die Restzeit zu rechnen ist, bei Strafantritt vor 2000.
@key p165/abs2
@key p166/z2/satz1
@key p166/z2/satz2
@key p166/z2/lita
@key p169/z2 -/
def unterbrechungWieParagraph99 (tag : Datum) (u : Unterbringung) (keineStrafbareHandlung : Wertung) (v : Vollzug) (anlass : Anlass) (gefaehrlich : Bool) (tage : Nat)
    (unterkunftGesichert : Bool) : Option Folge :=
  if !seit standP166 tag then none
  else if u = .forensischOhneStrafe && anlass != .ueberfuehrung then some .ausgeschlossen
  else if (AustrianLawLean.StVG.Ausgang.restzeitGrenzeJahre anlass).isSome && !AustrianLawLean.StVG.Geltung.tageRechenbar [v.antritt] then none
  else
    let pruefung := AustrianLawLean.StVG.Ausgang.unterbrechung v (Datum.toTag tag) anlass gefaehrlich tage unterkunftGesichert
    some (match keineStrafbareHandlung, pruefung with
      | .nein, _ => .ausgeschlossen
      | _, .zuGewaehren => Folge.nurWenn keineStrafbareHandlung
      | _, _ => .ausgeschlossen)

/-- § 166 Z 2 Satz 1, 2 und lit b Satz 1 und 2: Unterbrechung zur Behandlung oder zur Vorbereitung auf das Leben in Freiheit, bis zu einem Monat. Nach § 99 (‚dem Sinne nach‘) zusätzlich keine besondere Gefährlichkeit und gesicherte Unterkunft und gesicherter Unterhalt. `beginn`, `ende`: Tage der Unterbrechung; der Tag des Monatsjahrestags ist offen (Lesart).
@key p166/z2/litb/satz1
@key p166/z2/litb/satz2
@key p169/z2 -/
def unterbrechungZurBehandlung (tag : Datum) (keineStrafbareHandlung zurBehandlungNotwendigOderZweckmaessig zurVorbereitungNotwendigOderZweckmaessig besondersGefaehrlich : Wertung)
    (unterkunftUndUnterhaltGesichert : Bool) (beginn ende : Datum) : Option Folge :=
  if !seit standP166 tag then none
  else
    let monatsende := Datum.plusMonate beginn 1
    let dauer : Wertung := if Datum.lt ende monatsende then .ja else if Datum.lt monatsende ende then .nein else .offen
    let anlass := Wertung.oder zurBehandlungNotwendigOderZweckmaessig zurVorbereitungNotwendigOderZweckmaessig
    let paragraph99 := Wertung.und (Wertung.nicht besondersGefaehrlich) (Wertung.ofBool unterkunftUndUnterhaltGesichert)
    some (match Wertung.und keineStrafbareHandlung paragraph99, dauer, anlass with
      | .nein, _, _ => .ausgeschlossen
      | _, .nein, _ => .ausgeschlossen
      | _, _, .nein => .nichtGeregelt
      | .ja, .ja, .ja => .nichtAusgeschlossen
      | _, _, _ => .offen)

/-- Wer über die Unterbrechung entscheidet. -/
inductive Entscheider where
  | vollzugsgericht
  | anstaltsleiter
  deriving DecidableEq, Repr

/-- § 166 Z 2 lit b Satz 3: Mehr als vierzehn Tage: Vollzugsgericht; sonst der Anstaltsleiter (§ 99 Abs 5 dem Sinne nach, Lesart).
@key p166/z2/litb/satz3 -/
def entscheiderUnterbrechung (tag : Datum) (tage : Nat) : Option Entscheider :=
  if !seit standP166 tag then none
  else some (if 14 < tage then .vollzugsgericht else .anstaltsleiter)

/-! ## § 169 Z 3 und § 177: Entlassungsvollzug -/

/-- Monate vor dem Ablauf der Anhaltezeit, in denen der Entlassungsvollzug beginnt. -/
def monateVorEnde : Massnahme → Option Nat
  | .entwoehnung => some 3
  | .rueckfall => some 6
  | .forensisch => none

/-- §§ 169 Z 3 und 177: Hat der Entlassungsvollzug zu beginnen? Nur wenn nicht voraussichtlich bedingt entlassen wird, ab drei (Entwöhnung) oder sechs (Rückfall) Monaten vor dem Ablauf der Anhaltezeit (§ 25 Abs 1 StGB: zwei oder zehn Jahre).
    `none` beim forensisch-therapeutischen Zentrum und vor dem 1. Jänner 2010.
@key p169/z3
@key p177/t1 -/
def entlassungsvollzugBeginnt (tag : Datum) (m : Massnahme) (beginnDerAnhaltung : Datum) (voraussichtlichBedingt : Wertung) : Option Folge :=
  if !seit standP166 tag then none
  else
    match AustrianLawLean.StGB.VorbeugendeMassnahmen.hoechstdauerMonate m, monateVorEnde m with
    | some hoechst, some vor =>
      let erster := Datum.plusMonate beginnDerAnhaltung (hoechst - vor)
      some (match voraussichtlichBedingt with
        | .ja => .nichtGeregelt
        | w => if Datum.lt tag erster then .nichtGeregelt else Folge.angeordnet (Wertung.nicht w))
    | _, _ => none

/-! ## Grenzfälle -/

/-- § 164 Abs 2, § 168 Abs 2 (Soll). -/
theorem stvgUnwertAufzeigen :
    unwertAufzeigen ⟨2026, 12, 1⟩ .forensisch .ja = some .besteht ∧ unwertAufzeigen ⟨2026, 12, 1⟩ .entwoehnung .nein = some .nichtGeregelt
      ∧ unwertAufzeigen ⟨2026, 12, 1⟩ .entwoehnung .offen = some .offen ∧ unwertAufzeigen ⟨2026, 12, 1⟩ .rueckfall .ja = some .nichtGeregelt
      ∧ unwertAufzeigen ⟨2009, 12, 31⟩ .forensisch .ja = none ∧ unwertAufzeigen ⟨2010, 1, 1⟩ .forensisch .ja = some .besteht := by decide

/-- § 165: Beschwerderechte und Menschenwürde nie, andere Rechte nur, wenn unerlässlich. -/
theorem stvgRechteNie :
    beschraenkung ⟨2026, 12, 1⟩ .beschwerderecht .ja false .nein = some .ausgeschlossen
      ∧ beschraenkung ⟨2026, 12, 1⟩ .menschenwuerde .ja true .nein = some .ausgeschlossen
      ∧ beschraenkung ⟨2026, 12, 1⟩ .anderesNachP20bis129 .ja false .ja = some .nichtAusgeschlossen
      ∧ beschraenkung ⟨2026, 12, 1⟩ .anderesNachP20bis129 .nein false .nein = some .ausgeschlossen
      ∧ beschraenkung ⟨2026, 12, 1⟩ .anderesNachP20bis129 .offen false .nein = some .offen
      ∧ beschraenkung ⟨2026, 12, 1⟩ .anderes .ja false .nein = some .nichtGeregelt
      ∧ beschraenkung ⟨2026, 12, 1⟩ .anderesNachP20bis129 .ja true .ja = some .ausgeschlossen
      ∧ beschraenkung ⟨2026, 12, 1⟩ .anderesNachP20bis129 .ja true .offen = some .offen
      ∧ beschraenkung ⟨2026, 12, 1⟩ .anderesNachP20bis129 .ja true .nein = some .nichtAusgeschlossen
      ∧ beschraenkung ⟨2009, 12, 31⟩ .menschenwuerde .ja true .nein = none := by decide

/-- § 165 Abs 1 Z 1 Satz 4 und § 166 Z 1 Satz 2. -/
theorem stvgBeschwerdeUndAbweichung :
    beschwerdeZuruecklegen ⟨2026, 12, 1⟩ .ja .ja = some .besteht ∧ beschwerdeZuruecklegen ⟨2026, 12, 1⟩ .ja .nein = some .nichtGeregelt
      ∧ beschwerdeZuruecklegen ⟨2026, 12, 1⟩ .nein .ja = some .nichtGeregelt ∧ beschwerdeZuruecklegen ⟨2026, 12, 1⟩ .offen .ja = some .offen
      ∧ beschwerdeZuruecklegen ⟨2009, 12, 31⟩ .ja .ja = none
      ∧ abweichungAnordnen ⟨2026, 12, 1⟩ .ja .nichtAusgeschlossen = some .besteht ∧ abweichungAnordnen ⟨2026, 12, 1⟩ .ja .ausgeschlossen = some .ausgeschlossen
      ∧ abweichungAnordnen ⟨2026, 12, 1⟩ .nein .nichtAusgeschlossen = some .nichtGeregelt ∧ abweichungAnordnen ⟨2026, 12, 1⟩ .offen .nichtAusgeschlossen = some .offen
      ∧ abweichungAnordnen ⟨2026, 12, 1⟩ .ja .offen = some .offen ∧ abweichungAnordnen ⟨2009, 12, 31⟩ .ja .nichtAusgeschlossen = none := by decide

/-- Muster: vier Jahre Strafzeit ab 1. Jänner 2027. -/
def beispielVollzug : Vollzug := { antritt := ⟨2027, 1, 1⟩, strafzeit := ⟨48, 0⟩ }

/-- Muster: Strafantritt vor 2000 (im Maßnahmenvollzug möglich). -/
def beispielVollzugAlt : Vollzug := { antritt := ⟨1999, 12, 31⟩, strafzeit := ⟨480, 0⟩ }

/-- § 166 Z 2 lit a: ohne Strafe nie (Z 1 und 2), die Überführung schon; sonst mit den Grenzen des § 99; vor 2000 keine Tageszählung. -/
theorem stvgUnterbrechungOhneStrafe :
    unterbrechungWieParagraph99 ⟨2028, 1, 1⟩ .forensischOhneStrafe .ja beispielVollzug .angehoerigeAufsuchen false 3 true = some .ausgeschlossen
      ∧ unterbrechungWieParagraph99 ⟨2028, 1, 1⟩ .forensischOhneStrafe .ja beispielVollzug .wirtschaftsbetrieb false 3 true = some .ausgeschlossen
      ∧ unterbrechungWieParagraph99 ⟨2028, 1, 1⟩ .forensischOhneStrafe .ja beispielVollzug .ueberfuehrung false 14 true = some .nichtAusgeschlossen
      ∧ unterbrechungWieParagraph99 ⟨2028, 1, 1⟩ .forensischOhneStrafe .ja beispielVollzug .ueberfuehrung false 15 true = some .ausgeschlossen
      ∧ unterbrechungWieParagraph99 ⟨2028, 1, 1⟩ .forensischOhneStrafe .ja beispielVollzugAlt .ueberfuehrung false 14 true = some .nichtAusgeschlossen
      ∧ unterbrechungWieParagraph99 ⟨2028, 1, 1⟩ .forensischNebenStrafe .ja beispielVollzug .angehoerigeAufsuchen false 3 true = some .nichtAusgeschlossen
      ∧ unterbrechungWieParagraph99 ⟨2028, 1, 1⟩ .entwoehnung .nein beispielVollzug .angehoerigeAufsuchen false 3 true = some .ausgeschlossen
      ∧ unterbrechungWieParagraph99 ⟨2028, 1, 1⟩ .entwoehnung .offen beispielVollzug .angehoerigeAufsuchen false 3 true = some .offen
      ∧ unterbrechungWieParagraph99 ⟨2027, 1, 1⟩ .entwoehnung .ja beispielVollzug .angehoerigeAufsuchen false 3 true = some .ausgeschlossen
      ∧ unterbrechungWieParagraph99 ⟨2028, 1, 1⟩ .entwoehnung .ja beispielVollzug .angehoerigeAufsuchen true 3 true = some .ausgeschlossen
      ∧ unterbrechungWieParagraph99 ⟨2028, 1, 1⟩ .entwoehnung .ja beispielVollzug .angehoerigeAufsuchen false 9 true = some .ausgeschlossen
      ∧ unterbrechungWieParagraph99 ⟨2028, 1, 1⟩ .entwoehnung .ja beispielVollzug .angehoerigeAufsuchen false 3 false = some .ausgeschlossen
      ∧ unterbrechungWieParagraph99 ⟨2028, 1, 1⟩ .entwoehnung .ja beispielVollzugAlt .angehoerigeAufsuchen false 3 true = none
      ∧ unterbrechungWieParagraph99 ⟨2009, 12, 31⟩ .entwoehnung .ja beispielVollzug .angehoerigeAufsuchen false 3 true = none := by decide +kernel

/-- Lit b: ein Monat, Grenztage, Unterkunft und Gefährlichkeit. -/
theorem stvgUnterbrechungBehandlung :
    unterbrechungZurBehandlung ⟨2026, 12, 1⟩ .ja .ja .nein .nein true ⟨2027, 1, 10⟩ ⟨2027, 2, 9⟩ = some .nichtAusgeschlossen
      ∧ unterbrechungZurBehandlung ⟨2026, 12, 1⟩ .ja .ja .nein .nein true ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ = some .offen
      ∧ unterbrechungZurBehandlung ⟨2026, 12, 1⟩ .ja .ja .nein .nein true ⟨2027, 1, 10⟩ ⟨2027, 2, 11⟩ = some .ausgeschlossen
      ∧ unterbrechungZurBehandlung ⟨2026, 12, 1⟩ .ja .nein .ja .nein true ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ = some .nichtAusgeschlossen
      ∧ unterbrechungZurBehandlung ⟨2026, 12, 1⟩ .ja .nein .nein .nein true ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ = some .nichtGeregelt
      ∧ unterbrechungZurBehandlung ⟨2026, 12, 1⟩ .nein .ja .ja .nein true ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ = some .ausgeschlossen
      ∧ unterbrechungZurBehandlung ⟨2026, 12, 1⟩ .offen .ja .nein .nein true ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ = some .offen
      ∧ unterbrechungZurBehandlung ⟨2026, 12, 1⟩ .ja .offen .nein .nein true ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ = some .offen
      ∧ unterbrechungZurBehandlung ⟨2026, 12, 1⟩ .ja .ja .ja .nein false ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ = some .ausgeschlossen
      ∧ unterbrechungZurBehandlung ⟨2026, 12, 1⟩ .ja .ja .ja .ja true ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ = some .ausgeschlossen
      ∧ unterbrechungZurBehandlung ⟨2026, 12, 1⟩ .ja .ja .ja .offen true ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ = some .offen
      ∧ unterbrechungZurBehandlung ⟨2009, 12, 31⟩ .ja .ja .nein .nein true ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ = none := by decide

/-- Vierzehn Tage. -/
theorem stvgUnterbrechungGericht :
    entscheiderUnterbrechung ⟨2026, 12, 1⟩ 14 = some .anstaltsleiter ∧ entscheiderUnterbrechung ⟨2026, 12, 1⟩ 15 = some .vollzugsgericht
      ∧ entscheiderUnterbrechung ⟨2009, 12, 31⟩ 15 = none := by decide

/-- Beginn: Entwöhnung nach 21 Monaten, Rückfall nach 114 Monaten. -/
theorem stvgEntlassungsvollzugBeginn :
    entlassungsvollzugBeginnt ⟨2028, 9, 30⟩ .entwoehnung ⟨2027, 1, 1⟩ .nein = some .nichtGeregelt
      ∧ entlassungsvollzugBeginnt ⟨2028, 10, 1⟩ .entwoehnung ⟨2027, 1, 1⟩ .nein = some .besteht
      ∧ entlassungsvollzugBeginnt ⟨2028, 10, 1⟩ .entwoehnung ⟨2027, 1, 1⟩ .offen = some .offen
      ∧ entlassungsvollzugBeginnt ⟨2028, 10, 1⟩ .entwoehnung ⟨2027, 1, 1⟩ .ja = some .nichtGeregelt
      ∧ entlassungsvollzugBeginnt ⟨2036, 6, 30⟩ .rueckfall ⟨2027, 1, 1⟩ .nein = some .nichtGeregelt
      ∧ entlassungsvollzugBeginnt ⟨2036, 7, 1⟩ .rueckfall ⟨2027, 1, 1⟩ .nein = some .besteht
      ∧ entlassungsvollzugBeginnt ⟨2028, 10, 1⟩ .forensisch ⟨2027, 1, 1⟩ .nein = none
      ∧ entlassungsvollzugBeginnt ⟨2009, 12, 31⟩ .entwoehnung ⟨2007, 1, 1⟩ .nein = none := by decide

end AustrianLawLean.StVG.MassnahmenVollzug
