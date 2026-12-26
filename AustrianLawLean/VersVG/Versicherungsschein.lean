import AustrianLawLean.VersVG.Form

/-!
# Die Polizze: was gilt, wenn sie vom Antrag abweicht (§§ 3, 4, 5, 5b VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 3 (`NOR40138447`), § 4 (`NOR40138448`), § 5 (`NOR40138449`), § 5b (`NOR40204672`).

Die Polizze (im Gesetz: Versicherungsschein) hält fest, was versichert ist. Manchmal steht darin etwas anderes, als man beantragt hat.

* **Schlechter als beantragt:** Hat der Versicherer nicht deutlich auf jede Abweichung hingewiesen, gilt der Antrag. Hat er es getan, muss man binnen eines Monats widersprechen, sonst gilt die Polizze.
* **Besser als beantragt:** Die Polizze gilt, wenn man nicht widerspricht.
* **Verloren?** Man kann eine Ersatzurkunde verlangen, auf eigene Kosten.
* **Abschriften der eigenen Erklärungen** kann man jederzeit verlangen. Solange sie nicht da sind, stehen Fristen gegenüber dem Versicherer still, nicht aber die Frist für eine Klage.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 3 bis 5, 5b (Justiz), dazu Suche in den Entscheidungstexten.

* **OGH RS0115115** (`ECLI:AT:OGH0002:2001:RS0115115`): Die Genehmigung ist nur anzunehmen, wenn drei Voraussetzungen zusammen erfüllt sind: Hinweis auf die Folge, auffällige Form, jede Abweichung einzeln genannt.
* **OGH RS0080309** (`ECLI:AT:OGH0002:1987:RS0080309`): § 5 Abs 1 gilt für alle Abweichungen, Abs 2 und 3 nur für solche, »die den Versicherungsnehmer benachteiligen«. **OGH RS0121820** (`ECLI:AT:OGH0002:2007:RS0121820`): Ob etwas günstig ist, wird aus Sicht des Kunden beurteilt.
* **OGH RS0113821** (`ECLI:AT:OGH0002:2000:RS0113821`): Hängt es »vom Lauf der Dinge ab«, ob die Abweichung günstig ist, gilt ohne Hinweis der Antrag.
* **OGH RS0080284** (`ECLI:AT:OGH0002:1975:RS0080284`): Das gilt auch, wenn der Versicherer von der Abweichung nichts wissen konnte. **OGH RS0111870** (`ECLI:AT:OGH0002:1999:RS0111870`): Ab Zugang des Antrags trifft »das Risiko falscher oder unvollständiger Übermittlung den Versicherer«. Die ältere Linie (**OGH RS0080340** (`ECLI:AT:OGH0002:1979:RS0080340`)) ist damit überholt.
* **OGH RS0118105** (`ECLI:AT:OGH0002:2003:RS0118105`): § 5 Abs 2 gilt »auch für Folgepolizzen«.
* **OGH RS0121870** (`ECLI:AT:OGH0002:2007:RS0121870`): Weicht nichts vom Antrag ab, ist die Polizze eine »bloße Beweisurkunde«. Vermutet wird, dass sie stimmt; das Gegenteil kann man beweisen.
* **OGH RS0132316** (`ECLI:AT:OGH0002:2018:RS0132316`): Abschriften kann man verlangen, bis »keine Ansprüche aus dem Versicherungsvertrag mehr geltend gemacht werden können«.
* **OGH RS0133716** (`ECLI:AT:OGH0002:2021:RS0133716`): »Klagen sind keine fristgebundenen Handlungen im Sinne des § 3 Abs 3 letzter Satz VersVG.«
* **OGH RS0080242** (`ECLI:AT:OGH0002:1949:RS0080242`): Eine Lebensversicherungspolizze, die nicht auf den Inhaber lautet, ist kein Wertpapier.

**Materialien:** 1632 BlgNR XXIV. GP zu § 3: Muss die Polizze elektronisch und auf Papier kommen, beginnt der Monat des § 5 erst, wenn beides da ist. 1553 BlgNR XVIII. GP zu § 5b: Der Makler, den der Kunde beauftragt hat, ist kein ‚Beauftragter‘ des Versicherers.

## Befunde

* **Schweigen schadet nur nach einem deutlichen Hinweis** (`versvg_polizze_weicht_ab`): Fehlt einer der drei Teile, gilt der Antrag, egal wie lange man wartet.
* **Zu günstig darf die Polizze sein** (`versvg_polizze_weicht_ab`): Bei einem Irrtum zum Vorteil des Kunden braucht es keinen Hinweis.
* **Eine E-Mail genügt für den Widerspruch,** wenn der Vertrag nach dem 1. Juli 2012 geschlossen wurde. Bei älteren Verträgen war eine Unterschrift nötig (`versvg_widerspruch_form`).
* **Die Lebensversicherung kommt immer auch auf Papier** (`versvg_schein_uebermittlung`).

## Auslegung

* **§ 3 Abs 1:** Ohne vereinbarte elektronische Kommunikation gibt es die Polizze auf Papier. Bei Verträgen bis zum 1. Juli 2012 musste die Urkunde ausgehändigt werden (`NOR12026416`); ob eine elektronische genügte, ist `offen`.
* **§ 3 Abs 3 Satz 3:** Die Frist verlängert sich um die Tage zwischen dem Verlangen und dem Einlangen. Ob der Tag des Verlangens mitzählt, ist unklar; dieser eine Tag bleibt `offen`.
* **§ 5 Abs 1:** Gemeint ist der Tag, an dem der Widerspruch beim Versicherer ankommt. Ein Monatsende am Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag (§ 903 ABGB).
* **§ 5, rechtzeitig widersprochen:** Dann ist die Abweichung nicht genehmigt. Ob überhaupt ein Vertrag besteht, richtet sich nach den allgemeinen Regeln (`nichtGenehmigt`).
* **§ 5, mehrere Abweichungen:** Jede wird für sich geprüft („insoweit“).
* **§ 5, alte Verträge:** Seit Juli 2012 muss der Versicherer einen bloßen Formfehler sofort beanstanden (§ 1b Abs 2). Bei einer späteren E-Mail zu einem alten Vertrag ist das Ergebnis darum `offen`.
* **§ 4 Abs 2:** Der Ersatz durch ein beglaubigtes Anerkenntnis gilt nicht für Scheine auf den Inhaber oder an Order.

## Zeitlicher Bereich

Die Fassung vom 1. Juli 2012 gilt für Vereinbarungen nach diesem Tag (§ 191c Abs 11). Für Verträge ab dem 6. April 1959 war der Inhalt gleich, nur musste der Widerspruch „schriftlich“ sein (`NOR12026418`). Für noch ältere gibt es kein Ergebnis. Die Kopie des Antrags (§ 5b Abs 1) gibt es für Anträge ab 1. Jänner 1995; bis Juni 2012 stand dort „schriftliche Vertragserklärung“ (`NOR12037659`).

## Nicht modelliert

* @nicht-modelliert p3/abs3/satz2: Der Versicherer muss mit der Polizze auf das Recht auf Abschriften hinweisen; eine Folge nennt das Gesetz nicht.
* @nicht-modelliert p3/abs4: Ersatzurkunde und Abschriften zahlt der Kunde, auf Verlangen im Voraus.
* @nicht-modelliert p5/abs4: Ein Verzicht auf die Anfechtung wegen Irrtums ist immer unwirksam.
* Die Kraftloserklärung verlorener Urkunden selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5, 5b Abs 1 VersVG (Übermittlung der Polizze, Ersatzurkunde, Abschriften, Inhaberpolizze, Abweichung vom Antrag), OGH RS0115115, RS0113821, RS0133716 | `versvg_schein_uebermittlung`, `versvg_ersatzurkunde`, `versvg_abschriften`, `versvg_abschriften_hemmung`, `versvg_inhaberschein`, `versvg_polizze_weicht_ab`, `versvg_widerspruch_form`, `versvg_antragskopie`

namespace AustrianLawLean.VersVG.Versicherungsschein

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Form (Abgabe formErfuellt)

/-! ## Übermittlung, Ersatz und Abschriften (§ 3) -/

/-- Auf wen die Polizze lautet. -/
inductive Lautend where
  /-- Auf einen Namen. -/
  | namen
  /-- Auf den Inhaber. -/
  | inhaber
  /-- An Order. -/
  | order
  deriving DecidableEq, Repr

/-- Wie die Polizze gekommen ist. -/
structure Uebermittlung where
  /-- Auf Papier. -/
  papier : Bool
  /-- Elektronisch. -/
  elektronisch : Bool
  /-- Vom Versicherer unterzeichnet; eine nachgebildete Unterschrift genügt. -/
  unterzeichnet : Bool
  deriving DecidableEq, Repr

/-- **§ 3 Abs 1:** Hat der Versicherer die Polizze richtig übermittelt? `vereinbart`: elektronische Kommunikation nach § 5a. `leben`: Lebens-, Berufsunfähigkeits- oder Pensionsversicherung. Verträge vor dem 6. April 1959: kein Ergebnis.
    * @key p3/abs1/satz1
    * @key p3/abs1/satz2
    * @key p3/abs1/satz3
    * @key p3/abs1/satz4 -/
def richtigUebermittelt (vertrag : Datum) (vereinbart : Wertung) (leben : Bool) (l : Lautend) (u : Uebermittlung) : Option Wertung :=
  if Datum.lt vertrag ⟨1959, 4, 6⟩ then none
  else some (if !u.unterzeichnet then .nein
    else if u.papier then .ja
    else if !u.elektronisch then .nein
    else if Datum.le vertrag ⟨2012, 7, 1⟩ then .offen
    else if leben || l = .inhaber then .nein
    else vereinbart)

/-- **§ 3 Abs 2:** Muss der Versicherer eine Ersatzurkunde ausstellen? `kraftlosNoetig`: Diese Urkunde muss vorher vom Gericht für kraftlos erklärt werden.
    * @key p3/abs2/satz1
    * @key p3/abs2/satz2 -/
def ersatzurkunde (verlorenOderVernichtet kraftlosNoetig kraftlosErklaert : Bool) : Bool :=
  verlorenOderVernichtet && (!kraftlosNoetig || kraftlosErklaert)

/-- Wovon der Kunde eine Abschrift will. -/
inductive Unterlage where
  /-- Eine Erklärung, die er selbst zum Vertrag abgegeben hat, etwa sein Antrag. -/
  | eigeneErklaerung
  /-- Etwas anderes, etwa eine interne Notiz des Versicherers. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 3 Abs 3 Satz 1 mit OGH RS0132316:** Kann der Kunde die Abschrift nach § 3 verlangen? `anspruchMoeglich`: Aus dem beendeten Vertrag kann noch ein Anspruch bestehen, der nicht verjährt ist.
    * @key p3/abs3/satz1 -/
def abschriftVerlangen (u : Unterlage) (vertragLaeuft anspruchMoeglich : Bool) : Bool :=
  u = .eigeneErklaerung && (vertragLaeuft || anspruchMoeglich)

/-- Wofür die Frist läuft. -/
inductive Handlung where
  /-- Eine Erklärung oder Meldung an den Versicherer. -/
  | gegenueberVersicherer
  /-- Eine Klage. -/
  | klage
  deriving DecidableEq, Repr

/-- **§ 3 Abs 3 Satz 3:** Liegt der Tag `tag` noch in der Frist mit dem rechnerischen Ende `ende`, wenn der Kunde dafür Abschriften brauchte und sie verlangt hat? `eingelangt`: wann sie kamen. `schonVorher`: Er hatte sie schon früher bekommen. Fristen vor dem Jahr 2000: kein Ergebnis.
    * @key p3/abs3/satz3 -/
def inFristMitAbschriften (h : Handlung) (schonVorher : Bool) (ende verlangt : Datum) (eingelangt : Option Datum) (tag : Datum) (k : Fristkalender := argKalender) : Option Wertung :=
  if verlangt.jahr < 2000 || ende.jahr < 2000 then none
  else if h = .klage || schonVorher || Datum.lt ende verlangt || Datum.lt tag verlangt then some (inFrist k ende tag)
  else match eingelangt with
    | none => some .ja
    | some e =>
      if Datum.lt tag e then some .ja
      else
        let tage := e.toTag - verlangt.toTag
        some (match inFrist k (ende.plusTage tage) tag with
          | .nein => if inFrist k (ende.plusTage (tage + 1)) tag = .nein then .nein else .offen
          | w => w)

/-! ## Zahlung gegen die Polizze (§ 4) -/

/-- Was jemand vorlegt, der Geld will. -/
structure Vorlage where
  /-- Er übergibt die Polizze auf Papier. -/
  papierUebergeben : Bool
  /-- Er hat nachgewiesen, dass ihm die Leistung zusteht. -/
  berechtigungNachgewiesen : Bool
  /-- Er sagt, er kann die Polizze nicht zurückgeben, und gibt ein gerichtlich oder notariell beglaubigtes Anerkenntnis, dass die Schuld erloschen ist. -/
  anerkenntnis : Bool
  deriving DecidableEq, Repr

/-- **§ 4 Abs 1 Satz 1, 3, Abs 2:** Darf der Versicherer die Zahlung verweigern, weil etwas an der Polizze oder am Nachweis fehlt? `nurGegenRueckgabe`: So steht es im Vertrag.
    * @key p4/abs1/satz1
    * @key p4/abs1/satz3
    * @key p4/abs2/satz1
    * @key p4/abs2/satz2 -/
def darfVerweigern (l : Lautend) (nurGegenRueckgabe : Bool) (v : Vorlage) : Bool :=
  match l with
  | .inhaber => !v.berechtigungNachgewiesen || !v.papierUebergeben
  | .namen => nurGegenRueckgabe && !v.papierUebergeben && !v.anerkenntnis
  | .order => nurGegenRueckgabe && !v.papierUebergeben

/-- **§ 4 Abs 1 Satz 2:** Der Versicherer hat an den Inhaber der Inhaberpolizze gezahlt. Ist er damit frei? `berechtigt`: Dem Empfänger stand das Geld zu.
    * @key p4/abs1/satz2 -/
def befreitDurchZahlung (berechtigt gutglaeubig : Wertung) : Wertung := berechtigt.oder gutglaeubig

/-! ## Abweichung vom Antrag (§ 5) -/

/-- Wie die Abweichung für den Kunden ist, aus seiner Sicht. -/
inductive Richtung where
  /-- Besser als beantragt. -/
  | guenstig
  /-- Schlechter. -/
  | unguenstig
  /-- Kann sich so oder so auswirken. -/
  | ungewiss
  deriving DecidableEq, Repr

/-- Wie der Versicherer bei der Übermittlung hingewiesen hat (§ 5 Abs 2). -/
structure Hinweis where
  /-- Darauf, dass Abweichungen ohne Widerspruch binnen eines Monats gelten. -/
  aufFolge : Bool
  /-- In einer besonderen Mitteilung oder einem auffälligen, hervorgehobenen Vermerk. -/
  auffaellig : Bool
  /-- Auf diese Abweichung einzeln. -/
  einzeln : Bool
  deriving DecidableEq, Repr

/-- Der Widerspruch des Kunden. -/
structure Widerspruch where
  /-- Tag, an dem er beim Versicherer ankam. -/
  zugang : Datum
  /-- In welcher Form. -/
  form : Abgabe
  deriving DecidableEq, Repr

/-- **§ 5 Abs 1:** Genügt die Form des Widerspruchs? Bei Verträgen nach dem 1. Juli 2012 die geschriebene Form, davor die Schriftform.
    * @key p5/abs1 -/
def formGenuegt (vertrag : Datum) (w : Widerspruch) : Wertung :=
  let neu := formErfuellt .geschrieben w.form
  let alt := formErfuellt .schriftform w.form
  if Datum.lt ⟨2012, 7, 1⟩ vertrag then neu
  else if vertrag = ⟨2012, 7, 1⟩ then (if neu = alt then neu else .offen)
  else if alt = .nein && Datum.lt ⟨2012, 6, 30⟩ w.zugang then .offen
  else alt

/-- Was bei der Abweichung gilt. -/
inductive Inhalt where
  /-- Was in der Polizze steht. -/
  | polizze
  /-- Was beantragt war. -/
  | antrag
  /-- Nichts davon ist genehmigt; es entscheiden die allgemeinen Regeln über Verträge. -/
  | nichtGenehmigt
  /-- Der Monat läuft noch. -/
  | laeuft
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 5 Abs 1 bis 3:** Polizze und Antrag weichen voneinander ab. Was gilt am Tag `heute`? Verträge vor dem 6. April 1959: kein Ergebnis.
    * @key p5/abs1
    * @key p5/abs2/satz1
    * @key p5/abs2/satz2
    * @key p5/abs3 -/
def wasGilt (vertrag : Datum) (r : Richtung) (h : Hinweis) (empfang : Datum) (widerspruch : Option Widerspruch) (heute : Datum) (k : Fristkalender := argKalender) : Option Inhalt :=
  if Datum.lt vertrag ⟨1959, 4, 6⟩ then none
  else if r ≠ .guenstig && !(h.aufFolge && h.auffaellig && h.einzeln) then some .antrag
  else
    let ende := empfang.plusMonate 1
    some (match widerspruch with
      | some w =>
        match (inFrist k ende w.zugang).und (formGenuegt vertrag w) with
        | .ja => .nichtGenehmigt
        | .offen => .offen
        | .nein => if inFrist k ende heute = .nein then .polizze else .laeuft
      | none =>
        match inFrist k ende heute with
        | .ja => .laeuft
        | .offen => .offen
        | .nein => .polizze)

/-! ## Kopie des Antrags (§ 5b Abs 1) -/

/-- Wem der Kunde den Antrag gegeben hat. -/
inductive Empfaenger where
  /-- Dem Versicherer selbst. -/
  | versicherer
  /-- Einem Agenten oder anderen Beauftragten des Versicherers. -/
  | beauftragter
  /-- Einem Makler, den der Kunde beauftragt hat. -/
  | makler
  deriving DecidableEq, Repr

/-- **§ 5b Abs 1:** Muss der Kunde sofort eine Kopie seines Antrags bekommen? Anträge vor 1995: kein Ergebnis.
    * @key p5b/abs1 -/
def kopieGeschuldet (antrag : Datum) (persoenlich : Bool) (e : Empfaenger) : Option Bool :=
  if Datum.lt antrag ⟨1995, 1, 1⟩ then none
  else some (persoenlich && e ≠ .makler)

/-! ## Sätze -/

/-- **Elektronisch genügt nur, wenn es vereinbart ist,** und nie bei der Lebensversicherung oder einer Polizze auf den Inhaber. Papier genügt immer, wenn die Polizze unterzeichnet ist. -/
theorem versvg_schein_uebermittlung :
    let neu : Datum := ⟨2026, 1, 1⟩; let pdf : Uebermittlung := ⟨false, true, true⟩; let papier : Uebermittlung := ⟨true, false, true⟩
    richtigUebermittelt neu .ja false .namen pdf = some .ja ∧
    richtigUebermittelt neu .nein false .namen pdf = some .nein ∧
    richtigUebermittelt neu .ja true .namen pdf = some .nein ∧
    richtigUebermittelt neu .ja false .inhaber pdf = some .nein ∧
    richtigUebermittelt neu .nein true .inhaber papier = some .ja ∧
    richtigUebermittelt neu .ja false .namen ⟨true, false, false⟩ = some .nein ∧
    richtigUebermittelt neu .ja false .namen ⟨false, false, true⟩ = some .nein ∧
    richtigUebermittelt ⟨2012, 7, 2⟩ .ja false .namen pdf = some .ja ∧
    richtigUebermittelt ⟨2012, 7, 1⟩ .ja false .namen pdf = some .offen ∧
    richtigUebermittelt ⟨1959, 4, 6⟩ .nein false .namen papier = some .ja ∧
    richtigUebermittelt ⟨1959, 4, 5⟩ .nein false .namen papier = none := by
  decide

/-- **Für eine verlorene Polizze gibt es Ersatz,** bei manchen Urkunden erst nach der Kraftloserklärung durch das Gericht. -/
theorem versvg_ersatzurkunde :
    ersatzurkunde true false false = true ∧ ersatzurkunde true true false = false ∧
    ersatzurkunde true true true = true ∧ ersatzurkunde false false false = false := by decide

/-- **Abschriften gibt es von eigenen Erklärungen,** nach dem Ende des Vertrags nur, solange noch etwas zu holen ist. -/
theorem versvg_abschriften :
    abschriftVerlangen .eigeneErklaerung true false = true ∧ abschriftVerlangen .eigeneErklaerung false true = true ∧
    abschriftVerlangen .eigeneErklaerung false false = false ∧ abschriftVerlangen .anderes true true = false := by decide

/-- **Die Frist wartet auf die Abschriften, die Klagefrist nicht.** Endet sie am 10. November 2026 und dauert die Zusendung zehn Tage, hat man bis zum 20. November Zeit. Am 21. (einem Samstag) hängt es davon ab, ob der erste Tag mitzählt; dann reicht es sogar bis Montag. -/
theorem versvg_abschriften_hemmung :
    let e : Datum := ⟨2026, 11, 10⟩; let v : Datum := ⟨2026, 11, 2⟩; let da : Option Datum := some ⟨2026, 11, 12⟩
    inFristMitAbschriften .gegenueberVersicherer false e v da ⟨2026, 11, 20⟩ = some .ja ∧
    inFristMitAbschriften .gegenueberVersicherer false e v da ⟨2026, 11, 23⟩ = some .offen ∧
    inFristMitAbschriften .gegenueberVersicherer false e v da ⟨2026, 11, 24⟩ = some .nein ∧
    inFristMitAbschriften .klage false e v da ⟨2026, 11, 11⟩ = some .nein ∧
    inFristMitAbschriften .klage false e v da ⟨2026, 11, 10⟩ = some .ja ∧
    inFristMitAbschriften .gegenueberVersicherer true e v da ⟨2026, 11, 11⟩ = some .nein ∧
    inFristMitAbschriften .gegenueberVersicherer false e v none ⟨2027, 3, 1⟩ = some .ja ∧
    inFristMitAbschriften .gegenueberVersicherer false e v (some ⟨2027, 3, 2⟩) ⟨2027, 3, 1⟩ = some .ja ∧
    inFristMitAbschriften .gegenueberVersicherer false e ⟨2026, 11, 11⟩ none ⟨2026, 11, 12⟩ = some .nein ∧
    inFristMitAbschriften .gegenueberVersicherer false e e none ⟨2026, 11, 12⟩ = some .ja ∧
    inFristMitAbschriften .gegenueberVersicherer false ⟨2000, 1, 10⟩ ⟨1999, 12, 31⟩ none ⟨2000, 1, 11⟩ = none ∧
    inFristMitAbschriften .gegenueberVersicherer false ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ none ⟨2000, 1, 11⟩ = none ∧
    inFristMitAbschriften .gegenueberVersicherer false ⟨2000, 1, 20⟩ ⟨2000, 1, 3⟩ none ⟨2000, 1, 24⟩ = some .ja ∧
    inFristMitAbschriften .gegenueberVersicherer false e v (some ⟨2026, 11, 10⟩) ⟨2026, 11, 19⟩ = some .offen ∧
    inFristMitAbschriften .gegenueberVersicherer false e v (some ⟨2026, 11, 10⟩) ⟨2026, 11, 20⟩ = some .nein := by
  decide +kernel

/-- **Bei der Inhaberpolizze braucht es Urkunde und Nachweis.** Zahlt der Versicherer in gutem Glauben an den Falschen, ist er trotzdem frei. Lautet die Polizze auf einen Namen, ersetzt ein beglaubigtes Anerkenntnis die verlorene Urkunde. -/
theorem versvg_inhaberschein :
    darfVerweigern .inhaber false ⟨true, true, false⟩ = false ∧ darfVerweigern .inhaber false ⟨true, false, false⟩ = true ∧
    darfVerweigern .inhaber false ⟨false, true, true⟩ = true ∧
    darfVerweigern .namen true ⟨false, false, true⟩ = false ∧ darfVerweigern .namen true ⟨false, false, false⟩ = true ∧
    darfVerweigern .namen false ⟨false, false, false⟩ = false ∧ darfVerweigern .namen true ⟨true, false, false⟩ = false ∧
    darfVerweigern .order true ⟨false, false, true⟩ = true ∧ darfVerweigern .order true ⟨true, false, false⟩ = false ∧
    darfVerweigern .order false ⟨false, false, false⟩ = false ∧
    befreitDurchZahlung .nein .ja = .ja ∧ befreitDurchZahlung .nein .nein = .nein ∧ befreitDurchZahlung .ja .nein = .ja := by
  decide

/-- **Ohne deutlichen Hinweis auf jede Verschlechterung gilt der Antrag.** Mit Hinweis gilt die Polizze, wenn man den Monat verstreichen lässt. Polizze bekommen am 2. November 2026: Widersprechen kann man bis zum 2. Dezember. -/
theorem versvg_polizze_weicht_ab :
    let v : Datum := ⟨2026, 11, 2⟩; let voll : Hinweis := ⟨true, true, true⟩
    let mail (t : Datum) : Option Widerspruch := some ⟨t, .text true⟩
    wasGilt v .unguenstig voll v none ⟨2026, 12, 2⟩ = some .laeuft ∧
    wasGilt v .unguenstig voll v none ⟨2026, 12, 3⟩ = some .polizze ∧
    wasGilt v .unguenstig voll v (mail ⟨2026, 12, 2⟩) ⟨2026, 12, 24⟩ = some .nichtGenehmigt ∧
    wasGilt v .unguenstig voll v (mail ⟨2026, 12, 3⟩) ⟨2026, 12, 24⟩ = some .polizze ∧
    wasGilt v .unguenstig voll v (some ⟨⟨2026, 11, 9⟩, .muendlich⟩) ⟨2026, 11, 10⟩ = some .laeuft ∧
    wasGilt v .unguenstig { voll with aufFolge := false } v none ⟨2028, 1, 1⟩ = some .antrag ∧
    wasGilt v .unguenstig { voll with auffaellig := false } v none ⟨2028, 1, 1⟩ = some .antrag ∧
    wasGilt v .unguenstig { voll with einzeln := false } v none ⟨2028, 1, 1⟩ = some .antrag ∧
    wasGilt v .ungewiss { voll with einzeln := false } v none ⟨2028, 1, 1⟩ = some .antrag ∧
    wasGilt v .guenstig ⟨false, false, false⟩ v none ⟨2026, 12, 3⟩ = some .polizze ∧
    wasGilt v .guenstig ⟨false, false, false⟩ v (mail ⟨2026, 11, 9⟩) ⟨2026, 12, 3⟩ = some .nichtGenehmigt ∧
    wasGilt v .unguenstig voll ⟨2026, 11, 5⟩ (mail ⟨2026, 12, 7⟩) ⟨2026, 12, 24⟩ = some .nichtGenehmigt ∧
    wasGilt v .unguenstig voll ⟨2026, 2, 26⟩ none ⟨2026, 3, 27⟩ = some .polizze ∧
    wasGilt v .unguenstig voll ⟨2026, 3, 3⟩ none ⟨2026, 4, 7⟩ = some .offen ∧
    wasGilt ⟨1959, 4, 6⟩ .unguenstig { voll with einzeln := false } ⟨1959, 5, 4⟩ none ⟨1959, 9, 1⟩ = some .antrag ∧
    wasGilt ⟨1959, 4, 5⟩ .unguenstig voll ⟨1959, 5, 4⟩ none ⟨1959, 9, 1⟩ = none := by
  decide +kernel

/-- **Eine E-Mail genügt bei Verträgen nach dem 1. Juli 2012.** Bei älteren war ein unterschriebener Brief nötig; kam die E-Mail erst nach Juni 2012, ist es offen. -/
theorem versvg_widerspruch_form :
    let mail (t : Datum) : Widerspruch := ⟨t, .text true⟩
    formGenuegt ⟨2012, 7, 2⟩ (mail ⟨2012, 7, 20⟩) = .ja ∧
    formGenuegt ⟨2012, 7, 1⟩ (mail ⟨2012, 7, 20⟩) = .offen ∧
    formGenuegt ⟨2012, 7, 1⟩ ⟨⟨2012, 7, 20⟩, .unterschrieben⟩ = .ja ∧
    formGenuegt ⟨2012, 7, 1⟩ ⟨⟨2012, 7, 20⟩, .muendlich⟩ = .nein ∧
    formGenuegt ⟨2012, 6, 1⟩ (mail ⟨2012, 6, 30⟩) = .nein ∧
    formGenuegt ⟨2012, 6, 20⟩ (mail ⟨2012, 7, 1⟩) = .offen ∧
    formGenuegt ⟨2012, 6, 20⟩ ⟨⟨2012, 7, 1⟩, .unterschrieben⟩ = .ja ∧
    formGenuegt ⟨2026, 1, 1⟩ ⟨⟨2026, 1, 9⟩, .muendlich⟩ = .nein := by
  decide

/-- **Wer den Antrag persönlich abgibt, bekommt sofort eine Kopie,** nicht aber vom eigenen Makler nach diesem Gesetz. -/
theorem versvg_antragskopie :
    kopieGeschuldet ⟨2026, 1, 1⟩ true .versicherer = some true ∧ kopieGeschuldet ⟨2026, 1, 1⟩ true .beauftragter = some true ∧
    kopieGeschuldet ⟨2026, 1, 1⟩ true .makler = some false ∧ kopieGeschuldet ⟨2026, 1, 1⟩ false .versicherer = some false ∧
    kopieGeschuldet ⟨1995, 1, 1⟩ true .versicherer = some true ∧ kopieGeschuldet ⟨1994, 12, 31⟩ true .versicherer = none := by
  decide

end AustrianLawLean.VersVG.Versicherungsschein
