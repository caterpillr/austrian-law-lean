import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Versichert schon vor der Polizze? Antrag, Rückwärtsversicherung und Diskriminierung (§§ 1 bis 2 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 1 (`NOR12026414`), § 1a (`NOR12037657`), § 1c (`NOR40168839`), § 1d (`NOR40144624`), § 2 (`NOR12037658`).

Wer ein Antragsformular des Versicherers unterschreibt, ist noch nicht versichert. Der Vertrag entsteht erst, wenn der Versicherer annimmt.

* **Das muss der Versicherer sagen.** Kann er den Hinweis nicht beweisen, ist man ab dem Antrag versichert, bis der Vertrag zustande kommt oder die Bindung endet. Das gilt nur für Anträge auf seinem Formular.
* **An das Formular ist man höchstens sechs Wochen gebunden,** außer man hat eine längere Frist wirklich ausgehandelt.
* **Gleicher Preis für Frauen und Männer** (§ 1c).
* **Eine Behinderung ist kein Grund für ein Nein,** wenn sich das Risiko versichern lässt, notfalls mit Zuschlag oder Ausschluss (§ 1d).
* **Rückwirkend versichern geht.** Wer aber weiß, dass der Schaden schon da ist, bekommt nichts (§ 2).

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 1 bis 2 (Justiz), dazu Suche in den Entscheidungstexten. Zu § 1a Abs 1 wurde keine Entscheidung gefunden.

* **OGH RS0120640** (`ECLI:AT:OGH0002:2006:RS0120640`): Ohne bewiesenen Hinweis ist der Kunde »so zu stellen, als hätte er im Zeitpunkt seiner Antragstellung erfolgreich vorläufige Deckung beantragt«.
* **OGH RS0123259** (`ECLI:AT:OGH0002:2008:RS0123259`): Auch bei dieser Deckung kann sich der Versicherer auf falsche Angaben im Antrag berufen (§ 16).
* **OGH RS0121646** (`ECLI:AT:OGH0002:2006:RS0121646`): Der Sofortschutz endet nach Treu und Glauben auch, wenn der Versicherer »jahrelang ohne ersichtlichen Grund auf die Antragstellung nicht reagiert« und der Kunde nicht nachfragt.
* **OGH RS0014062** (`ECLI:AT:OGH0002:1977:RS0014062`): Nimmt der Versicherer nach Ablauf der Bindung an, ist das ein neues Angebot an den Kunden.
* **OGH RS0135528** (`ECLI:AT:OGH0002:2025:RS0135528`): Der Ausschluss einer Geschlechtsumwandlung »auch bei Vorliegen von Krankheitswert und medizinischer Behandlungsnotwendigkeit« verstößt gegen § 1c.
* **OGH RS0133175** (`ECLI:AT:OGH0002:2020:RS0133175`): Eine Frist von zwei Jahren für kosmetische Operationen nach einem Unfall »ist für Frauen nicht mittelbar diskriminierend«.
* **OGH 7 Ob 131/25b** (`ECLI:AT:OGH0002:2026:0070OB00131.25B.0225.000`, Krankenversicherung bei Multipler Sklerose): Bleibt durch Zuschlag, Ausschluss oder geringere Leistung »ein versicherbares Risiko«, muss der Versicherer diesen Vertrag anbieten, »wenn der so gestaltete Vertrag den Bedürfnissen der Klägerin entspräche«. Das Erstgericht musste das neu prüfen.
* **OGH RS0080181** (`ECLI:AT:OGH0002:1967:RS0080181`): Leistungsfrei ist der Versicherer auch, wenn der Kunde vom Schaden erst »in der Zeit zwischen seiner Antragstellung und der Annahme des Antrages erfährt«.
* **OGH RS0080212** (`ECLI:AT:OGH0002:1977:RS0080212`): Wusste auch der Versicherer vom Schaden, bleibt er leistungsfrei, »jedoch gebührt ihm keine Prämie«. **OGH RS0080199** (`ECLI:AT:OGH0002:1967:RS0080199`): Er kann später auf die Leistungsfreiheit verzichten.
* **OGH 7 Ob 168/23s** (`ECLI:AT:OGH0002:2024:0070OB00168.23S.0417.000`): Die Ansicht, die Regel sei absolut zwingend, ist seit 7 Ob 5/89 aufgegeben. Mehr unter ‚Spannungen‘.

**Materialien:** 1553 BlgNR XVIII. GP zu § 1a: Für den Sofortschutz ist ein Teil der vereinbarten Prämie zu zahlen, nicht der teurere Tarif für kurze Verträge. 2005 BlgNR XXIV. GP zu § 1d: Krankheit und Behinderung sind zu unterscheiden.

## Befunde

* **Ein fehlender Beleg bringt Schutz** (`versvg_sofortschutz`): Brennt es drei Wochen nach dem Antrag, zahlt der Versicherer, wenn der Antrag auf seinem Formular stand und er den Hinweis nicht beweisen kann. Ein selbst geschriebener Antrag bringt diesen Schutz nicht.
* **Mehr als sechs Wochen helfen auch dem Kunden nicht** (`versvg_bindung`, `versvg_sofortschutz`): Mit der Bindung endet auch der Sofortschutz.
* **Der Tag des Antrags selbst ist offen** (`versvg_sofortschutz`): Es kommt auf die Uhrzeit an.
* **Ablehnen darf der Versicherer erst, wenn auch Zuschlag und Ausschluss nichts nützen** (`versvg_behinderung`).

## Spannungen

### Kann man vereinbaren, dass auch ein schon bekannter Schaden gedeckt ist?

**Art:** Höchstgericht

**Wortlaut:** § 2 Abs 2 Satz 2: „Weiß der Versicherungsnehmer beim Abschluß des Vertrages, daß der Versicherungsfall schon eingetreten ist, so ist der Versicherer von der Verpflichtung zur Leistung frei.“ (`NOR12037658`)

**Rechtsprechung:** Ältere Linie, **OGH RS0080155** (`ECLI:AT:OGH0002:1964:RS0080155`): Die Regel ist »nach ihrem Wortlaut absolut zwingend«. Dazu passt **OGH RS0080212** (`ECLI:AT:OGH0002:1977:RS0080212`): Wussten beide vom Schaden, zahlt der Versicherer nicht und bekommt keine Prämie. Jüngere Linie, **OGH RS0080215** (`ECLI:AT:OGH0002:1989:RS0080215`): Sie »ist grundsätzlich abdingbar«, stillschweigend schon dann, wenn beide vom Schaden wissen; **OGH RS0108998** (`ECLI:AT:OGH0002:1997:RS0108998`): ebenso, wenn der Schaden nach dem Antrag eintritt und der Versicherer rückwirkend auf den Tag des Antrags annimmt. **OGH 7 Ob 168/23s** (`ECLI:AT:OGH0002:2024:0070OB00168.23S.0417.000`): Die ältere Ansicht »wurde mit der Entscheidung 7 Ob 5/89 aufgegeben«. Gedeckt ist nach ständiger Rechtsprechung ein Schaden nach dem Antrag, den der Versicherer vor der Annahme kannte. Wussten beide schon beim Abschluss vom Schaden, berichtet die Entscheidung als herrschende Lehre: keine Leistung und keine Prämie; entscheiden musste sie das nicht.

**Modell:** `leistungsfrei` und `praemieRueckwaerts` nehmen dieselbe Sicht als Eingabe. Nach der jüngeren Linie ist der Fall `offen`, dass der Schaden schon vor dem Antrag da war und beide davon wussten: RS0080215 spricht für die Leistung, die herrschende Lehre dagegen. `versvg_rueckwaerts` zeigt, wo die Linien auseinandergehen. § 15a nennt § 2 nicht (`VersVG.Form`).

## Auslegung

* **§ 1 Abs 1:** Die Schadensversicherung ersetzt den Schaden, höchstens die vereinbarte Summe (§ 50). Eine Summenversicherung zahlt den vereinbarten Betrag, auch wenn der Schaden kleiner ist.
* **§ 1a Abs 1:** Die Frist von sechs Wochen rechnet das Modell ab dem Antrag. Ist der letzte Tag ein Samstag, Sonntag oder Feiertag, ist offen, ob die Bindung bis zum nächsten Werktag dauert. Ohne vereinbarte Frist gilt § 862 ABGB.
* **§ 1a Abs 2:** „bis zum Zustandekommen des Vertrags“. Kam der Vertrag erst nach dem Ende der Bindung zustande, passt der Satz nicht genau (es ist ein neues Angebot): `offen` für die Zeit dazwischen.
* **§ 1a Abs 2, Prämie:** Tag für Tag anteilig, auf ganze Cent abgerundet; die Rundung ist eine Annahme.
* **§ 1d Abs 1:** Ob ein Risiko versicherbar ist, ist Eingabe; laut 7 Ob 131/25b ist das Wort ‚unversicherbar‘ eng zu verstehen.
* **§ 1d Abs 3:** Fehlen Daten, muss der Versicherer die Gefahr nur dann medizinisch begründen, wenn der Kunde es verlangt.
* **§ 2 Abs 2 Satz 1** betrifft nur das Wissen, dass nichts mehr passieren kann. Ob der Versicherer eine Prämie bekommt, wenn der Kunde vom Schaden wusste, sagt das Gesetz seit 1995 nicht mehr. Wussten beide davon, hängt es an der Sicht (`Sicht`): Zahlt der Versicherer nicht, bekommt er auch keine Prämie; zahlt er, regelt § 2 die Prämie nicht.
* **§ 2 Abs 3:** Es zählt das Wissen des Vertreters und das des Vertretenen; das schlimmere entscheidet.

## Zeitlicher Bereich

* § 1a Abs 1: Anträge ab 1. Jänner 1995. § 1a Abs 2: Verträge ab 1. Jänner 1995 (§ 191b Abs 2 Z 1 und 7).
* § 1c: neue Verträge nach dem 20. Dezember 2012; § 1d: Verträge, Änderungen und Kündigungen nach dem 31. Dezember 2012 (§ 191c Abs 13).
* § 2: Für Verträge bis Ende 1994 gilt die alte Fassung (`NOR12026415`): Der Versicherer bekam die Prämie auch dann, wenn nur der Kunde vom Schaden wusste. Davor gab es die Regel seit dem 6. April 1959.

## Nicht modelliert

* @nicht-modelliert p1/abs2/satz1: Der Kunde muss die vereinbarte Prämie zahlen; was bei Verzug gilt, steht in `VersVG.Praemienverzug`.
* @nicht-modelliert p1/abs2/satz2: Auch der Beitrag bei einem Versicherungsverein auf Gegenseitigkeit ist eine Prämie.
* § 1c: die Ausnahme des § 93 Abs 7 VAG 2016 im Einzelnen (betriebliche Kollektivversicherung); ob sie greift, ist Eingabe.
* Schadenersatz wegen Diskriminierung nach dem Bundes-Behindertengleichstellungsgesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 1a, 1c, 1d, 2 VersVG (Bindung an den Antrag, Sofortschutz ohne Hinweis, Geschlecht, Behinderung, Rückwärtsversicherung), OGH 7 Ob 131/25b, 7 Ob 168/23s, RS0120640, RS0080215 | `versvg_leistung`, `versvg_bindung`, `versvg_sofortschutz`, `versvg_sofortschutz_praemie`, `versvg_geschlecht`, `versvg_behinderung`, `versvg_zuschlag`, `versvg_offenlegung`, `versvg_rueckwaerts`, `versvg_rueckwaerts_wissen`, `versvg_rueckwaerts_praemie`

namespace AustrianLawLean.VersVG.Abschluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Was versichert ist (§ 1) -/

/-- Zwei Arten der Versicherung. -/
inductive Art where
  /-- Schadensversicherung, etwa Haushalt oder Haftpflicht. -/
  | schaden
  /-- Vereinbarter Betrag, etwa in der Lebensversicherung oder bei dauernder Invalidität. -/
  | summe
  deriving DecidableEq, Repr

/-- **§ 1 Abs 1:** Was der Versicherer zahlt, in Cent. `vereinbart`: die vereinbarte Summe.
    * @key p1/abs1/satz1
    * @key p1/abs1/satz2 -/
def leistung (a : Art) (schaden vereinbart : Nat) : Nat :=
  match a with
  | .schaden => min schaden vereinbart
  | .summe => vereinbart

/-! ## Der Antrag auf dem Formular des Versicherers (§ 1a) -/

/-- 42 Tage nach `d`; auch vor dem Jahr 2000 richtig. -/
def sechsWochenNach (d : Datum) : Datum := (42).repeat Datum.folgetag d

/-- **§ 1a Abs 1:** Ist der Kunde am Tag `tag` noch an seinen Antrag gebunden? `vereinbartBis`: letzter Tag der Frist, die im Formular steht. `ausgehandelt`: Diese Frist wurde im Einzelnen ausgehandelt. Anträge vor 1995: kein Ergebnis.
    * @key p1a/abs1/satz1
    * @key p1a/abs1/satz2 -/
def gebunden (formblatt : Bool) (ausgehandelt : Wertung) (antrag vereinbartBis tag : Datum) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt antrag ⟨1995, 1, 1⟩ then none
  else
    let lang := inFristVerschiebungOffen k vereinbartBis tag
    let kurz := inFristVerschiebungOffen k (sechsWochenNach antrag) tag
    some (if !formblatt then lang
      else match ausgehandelt with
        | .ja => lang
        | .nein => lang.und kurz
        | .offen => lang.und (kurz.oder .offen))

/-- Ein Antrag an den Versicherer. -/
structure Antrag where
  /-- Der Antrag steht auf einem Formular, das der Versicherer verwendet. Nur dann gilt § 1a Abs 2. -/
  formblatt : Bool
  /-- Der Versicherer kann beweisen, dass er hingewiesen hat: Schutz erst mit der Polizze oder der Annahme. -/
  hinweisBewiesen : Bool
  /-- Es wurde ohnehin vorläufige Deckung vereinbart. -/
  vorlaeufigeDeckung : Bool
  /-- Dieses Risiko versichert der Versicherer nach seinen Grundsätzen nie. -/
  nieVersichert : Wertung
  /-- Tag, an dem der Antrag beim Versicherer oder seinem Agenten ankam. -/
  zugang : Datum
  /-- Beantragter späterer Beginn. -/
  beginn : Option Datum
  /-- Tag, an dem der Vertrag zustande kam. -/
  vertrag : Option Datum
  /-- Der Schutz ist nach Treu und Glauben schon vorher zu Ende gegangen (OGH RS0121646). -/
  treuUndGlauben : Wertung
  deriving DecidableEq, Repr

/-- **§ 1a Abs 2 Satz 2, 3:** Ist der Kunde am Tag `tag` durch das Gesetz geschützt, obwohl es noch keinen Vertrag gibt? `gebundenAmTag`: Ist er dann noch an den Antrag gebunden (`gebunden`)? `nein` heißt: nicht nach § 1a; vorläufige Deckung oder der Vertrag selbst können trotzdem schützen. Vor 1995: kein Ergebnis.
    * @key p1a/abs2/satz1
    * @key p1a/abs2/satz2
    * @key p1a/abs2/satz3 -/
def sofortschutz (a : Antrag) (gebundenAmTag : Wertung) (tag : Datum) : Option Wertung :=
  if Datum.lt (a.vertrag.getD a.zugang) ⟨1995, 1, 1⟩ then none
  else
    let begonnen (d : Datum) : Wertung := if tag = d then .offen else Wertung.ofBool (Datum.lt d tag)
    let ab := (begonnen a.zugang).und ((a.beginn.map begonnen).getD .ja)
    let bis := match a.vertrag with
      | none => gebundenAmTag
      | some v =>
        if Datum.lt v tag then .nein
        else if v = tag then .offen
        else gebundenAmTag.oder .offen
    some (if !a.formblatt || a.hinweisBewiesen || a.vorlaeufigeDeckung then .nein
      else (a.nieVersichert.nicht.und a.treuUndGlauben.nicht).und (ab.und bis))

/-- **§ 1a Abs 2 Satz 4:** Prämie für den Sofortschutz in Cent, aus der vereinbarten Jahresprämie.
    * @key p1a/abs2/satz4 -/
def praemieSofortschutz (jahrespraemieCent tage : Nat) : Nat := jahrespraemieCent * tage / 365

/-! ## Geschlecht und Behinderung (§§ 1c, 1d) -/

/-- Was im Vertrag steht. -/
inductive Klausel where
  /-- Andere Prämie oder Leistung für Frauen als für Männer. -/
  | nachGeschlecht
  /-- Keine Leistung für eine Geschlechtsangleichung. `behandlungNoetig`: Krankheitswert und medizinisch notwendig. -/
  | ohneAngleichung (behandlungNoetig : Bool)
  /-- Kosten einer kosmetischen Operation nach einem Unfall nur binnen zweier Jahre (OGH RS0133175). -/
  | fristKosmetischeOperation
  /-- Eine andere Regel, die für alle gleich gilt, aber ein Geschlecht stärker treffen kann. -/
  | fuerAlleGleich
  deriving DecidableEq, Repr

/-- **§ 1c:** Ist die Klausel wegen des Geschlechts verboten? `kollektiv`: betriebliche Kollektivversicherung (§ 93 VAG 2016). Verträge bis zum 20. Dezember 2012: kein Ergebnis.
    * @key p1c -/
def geschlechtVerboten (vertrag : Datum) (kollektiv : Wertung) : Klausel → Option Wertung
  | k => if Datum.lt vertrag ⟨2012, 12, 21⟩ then none
    else some (kollektiv.nicht.und (match k with
      | .nachGeschlecht => .ja
      | .ohneAngleichung noetig => if noetig then .ja else .offen
      | .fristKosmetischeOperation => .nein
      | .fuerAlleGleich => .offen))

/-- **§ 1d Abs 1, 4 mit OGH 7 Ob 131/25b:** Darf der Versicherer ablehnen? `wegenBehinderung`: Die Behinderung ist der Grund. `versicherbar`: Das Risiko lässt sich ohne Weiteres versichern. `mitMassnahmen`: mit Zuschlag, Ausschluss, Wartefrist oder geringerer Leistung. `brauchbar`: Dieser Vertrag entspricht noch dem Bedarf des Kunden. Entscheidungen vor 2013: kein Ergebnis.
    * @key p1d/abs1
    * @key p1d/abs4 -/
def ablehnungErlaubt (tag : Datum) (wegenBehinderung versicherbar mitMassnahmen brauchbar : Wertung) : Option Wertung :=
  if Datum.lt tag ⟨2013, 1, 1⟩ then none
  else some (wegenBehinderung.und (versicherbar.oder (mitMassnahmen.und brauchbar))).nicht

/-- **§ 1d Abs 2:** Darf der Versicherer diesen Zuschlag von einer Person mit Behinderung verlangen (oder von einer, die ihr nach Abs 4 gleichsteht)? Für andere Personen sagt die Funktion nichts. `bestimmend`: Die Gesundheit bestimmt in diesem Zweig das Risiko. `wesentlich`: Der Zustand dieser Person erhöht die Gefahr wesentlich. `errechnet`: Zuschlag nach der Risikokalkulation, in Cent. Verträge vor 2013: kein Ergebnis.
    * @key p1d/abs2/satz1
    * @key p1d/abs2/satz2 -/
def zuschlagErlaubt (vertrag : Datum) (bestimmend wesentlich : Wertung) (verlangt errechnet : Nat) : Option Wertung :=
  if Datum.lt vertrag ⟨2013, 1, 1⟩ then none
  else if verlangt = 0 then some .ja
  else some (bestimmend.und (wesentlich.und (Wertung.ofBool (decide (verlangt ≤ errechnet)))))

/-- Womit der Versicherer einen Zuschlag begründet hat. -/
structure Begruendung where
  /-- Die Daten und die Rechnung sind offengelegt. -/
  datenUndRechnung : Bool
  /-- Es gibt ausreichende statistische Daten. -/
  statistikReicht : Bool
  /-- Der Kunde verlangt eine medizinische Begründung. -/
  medizinVerlangt : Bool
  /-- Der Versicherer hat sie gegeben. -/
  medizinDargelegt : Bool
  /-- Gründe in einer eigenen Urkunde, spätestens mit der Polizze. -/
  eigeneUrkunde : Bool
  deriving DecidableEq, Repr

/-- **§ 1d Abs 3:** Hat der Versicherer den Zuschlag ordentlich offengelegt?
    * @key p1d/abs3/satz1
    * @key p1d/abs3/satz2
    * @key p1d/abs3/satz3 -/
def offengelegt (b : Begruendung) : Bool :=
  b.eigeneUrkunde && b.datenUndRechnung && (b.statistikReicht || !b.medizinVerlangt || b.medizinDargelegt)

/-! ## Rückwärtsversicherung (§ 2) -/

/-- Wann der Kunde vom eingetretenen Schaden erfuhr. -/
inductive Wissen where
  /-- Gar nicht vor dem Abschluss. -/
  | nichts
  /-- Nach dem Antrag, vor der Annahme; auch der Schaden ist erst nach dem Antrag eingetreten. -/
  | nachAntrag
  /-- Schon beim Antrag, oder der Schaden lag vor dem Antrag und er erfuhr davon vor der Annahme. -/
  | beimAntrag
  deriving DecidableEq, Repr

/-- **§ 2 Abs 3:** Schließt ein Vertreter ab, zählen beide; das frühere Wissen entscheidet.
    * @key p2/abs3 -/
def wissenMitVertreter : Wissen → Wissen → Wissen
  | .beimAntrag, _ | _, .beimAntrag => .beimAntrag
  | .nachAntrag, _ | _, .nachAntrag => .nachAntrag
  | .nichts, .nichts => .nichts

/-- Lässt sich § 2 Abs 2 Satz 2 im Vertrag ausschließen? -/
inductive Sicht where
  /-- Ja (jüngere Linie, OGH RS0080215, RS0108998). -/
  | abdingbar
  /-- Nein (ältere Linie, OGH RS0080155, seit 7 Ob 5/89 aufgegeben). -/
  | zwingend
  deriving DecidableEq, Repr

/-- Was die beiden vereinbart haben. -/
structure Rueckwaerts where
  /-- Ausdrücklich: Auch der schon bekannte Schaden ist gedeckt. -/
  ausdruecklich : Bool
  /-- Der Versicherer wusste beim Abschluss ebenfalls vom Schaden. -/
  versichererWusste : Bool
  /-- Er hat rückwirkend auf den Tag des Antrags angenommen. -/
  aufAntragstag : Bool
  /-- Er hat später auf die Leistungsfreiheit verzichtet. -/
  verzichtet : Bool
  deriving DecidableEq, Repr

/-- **§ 2 Abs 2 Satz 2:** Der Schaden war beim Abschluss schon eingetreten. Ist der Versicherer frei? `offen`: Der Schaden lag vor dem Antrag und beide wussten es (siehe ‚Spannungen‘).
    * @key p2/abs1
    * @key p2/abs2/satz2 -/
def leistungsfrei (s : Sicht) (w : Wissen) (r : Rueckwaerts) : Wertung :=
  if w = .nichts || r.verzichtet then .nein
  else match s with
    | .zwingend => .ja
    | .abdingbar =>
      if r.ausdruecklich || (w = .nachAntrag && (r.versichererWusste || r.aufAntragstag)) then .nein
      else if r.versichererWusste then .offen
      else .ja

/-- **§ 2 Abs 2:** Bekommt der Versicherer die Prämie? `nichtsMehrMoeglich`: Er wusste beim Abschluss, dass kein Schaden mehr eintreten kann. `kundeWusste`, `versichererWusste`: vom schon eingetretenen Schaden; wussten es beide, entscheidet dieselbe Sicht wie bei `leistungsfrei`. Verträge vor dem 6. April 1959: kein Ergebnis.
    * @key p2/abs2/satz1 -/
def praemieRueckwaerts (s : Sicht) (vertrag : Datum) (nichtsMehrMoeglich kundeWusste versichererWusste : Bool) : Option Ausgang :=
  if Datum.lt vertrag ⟨1959, 4, 6⟩ then none
  else some (if nichtsMehrMoeglich then .ausgeschlossen
    else if !kundeWusste then .besteht
    else if versichererWusste then (if s = .zwingend then .ausgeschlossen else .nichtGeregelt)
    else if Datum.lt vertrag ⟨1995, 1, 1⟩ then .besteht
    else .nichtGeregelt)

/-! ## Sätze -/

/-- **Wer 3 000 Euro Schaden hat und auf 5 000 versichert ist, bekommt 3 000.** Eine Summenversicherung über 5 000 zahlt 5 000. -/
theorem versvg_leistung :
    leistung .schaden 300000 500000 = 300000 ∧ leistung .schaden 700000 500000 = 500000 ∧
    leistung .summe 300000 500000 = 500000 := by decide

/-- **Drei Monate Bindung im Formular schrumpfen auf sechs Wochen.** Antrag am 2. November 2026: gebunden bis 14. Dezember. Ist die Frist ausgehandelt oder der Antrag selbst geschrieben, gelten die drei Monate. Endet die Frist an einem Feiertag, ist der nächste Werktag offen. -/
theorem versvg_bindung :
    let a : Datum := ⟨2026, 11, 2⟩; let b : Datum := ⟨2027, 2, 2⟩
    gebunden true .nein a b ⟨2026, 12, 14⟩ = some .ja ∧
    gebunden true .nein a b ⟨2026, 12, 15⟩ = some .nein ∧
    gebunden true .ja a b ⟨2026, 12, 15⟩ = some .ja ∧
    gebunden true .offen a b ⟨2026, 12, 15⟩ = some .offen ∧
    gebunden true .offen a b ⟨2026, 12, 14⟩ = some .ja ∧
    gebunden true .offen a b ⟨2027, 2, 3⟩ = some .nein ∧
    gebunden false .nein a b ⟨2027, 2, 2⟩ = some .ja ∧
    gebunden false .nein a b ⟨2027, 2, 3⟩ = some .nein ∧
    gebunden true .nein a ⟨2026, 11, 16⟩ ⟨2026, 11, 17⟩ = some .nein ∧
    gebunden true .nein ⟨2026, 11, 13⟩ b ⟨2026, 12, 28⟩ = some .offen ∧
    gebunden true .nein ⟨1995, 1, 1⟩ ⟨1995, 6, 1⟩ ⟨1995, 2, 12⟩ = some .ja ∧
    gebunden true .nein ⟨1995, 1, 1⟩ ⟨1995, 6, 1⟩ ⟨1995, 2, 17⟩ = some .nein ∧
    gebunden true .nein ⟨1994, 12, 31⟩ ⟨1995, 6, 1⟩ ⟨1995, 1, 5⟩ = none := by
  decide +kernel

/-- **Ohne bewiesenen Hinweis ist man ab dem Antrag auf dem Formular des Versicherers geschützt,** am Tag des Zugangs selbst je nach Uhrzeit. Mit dem Vertrag oder mit dem Ende der Bindung ist es vorbei. Ein beantragter späterer Beginn verschiebt den Schutz. -/
theorem versvg_sofortschutz :
    let a : Antrag := ⟨true, false, false, .nein, ⟨2026, 11, 2⟩, none, none, .nein⟩
    sofortschutz a .ja ⟨2026, 11, 1⟩ = some .nein ∧
    sofortschutz { a with formblatt := false } .ja ⟨2026, 11, 3⟩ = some .nein ∧
    sofortschutz a .ja ⟨2026, 11, 2⟩ = some .offen ∧
    sofortschutz a .ja ⟨2026, 11, 3⟩ = some .ja ∧
    sofortschutz a .nein ⟨2026, 12, 15⟩ = some .nein ∧
    sofortschutz { a with hinweisBewiesen := true } .ja ⟨2026, 11, 3⟩ = some .nein ∧
    sofortschutz { a with vorlaeufigeDeckung := true } .ja ⟨2026, 11, 3⟩ = some .nein ∧
    sofortschutz { a with nieVersichert := .ja } .ja ⟨2026, 11, 3⟩ = some .nein ∧
    sofortschutz { a with treuUndGlauben := .ja } .ja ⟨2029, 1, 3⟩ = some .nein ∧
    sofortschutz { a with beginn := some ⟨2026, 11, 20⟩ } .ja ⟨2026, 11, 19⟩ = some .nein ∧
    sofortschutz { a with beginn := some ⟨2026, 11, 20⟩ } .ja ⟨2026, 11, 20⟩ = some .offen ∧
    sofortschutz { a with beginn := some ⟨2026, 11, 20⟩ } .ja ⟨2026, 11, 21⟩ = some .ja ∧
    sofortschutz { a with vertrag := some ⟨2026, 11, 25⟩ } .ja ⟨2026, 11, 24⟩ = some .ja ∧
    sofortschutz { a with vertrag := some ⟨2026, 11, 25⟩ } .ja ⟨2026, 11, 25⟩ = some .offen ∧
    sofortschutz { a with vertrag := some ⟨2026, 11, 25⟩ } .ja ⟨2026, 11, 26⟩ = some .nein ∧
    sofortschutz { a with vertrag := some ⟨2026, 12, 23⟩ } .nein ⟨2026, 12, 20⟩ = some .offen ∧
    sofortschutz { a with zugang := ⟨1994, 12, 31⟩, vertrag := some ⟨1995, 1, 1⟩ } .ja ⟨1994, 12, 31⟩ = some .offen ∧
    sofortschutz { a with zugang := ⟨1994, 12, 1⟩, vertrag := some ⟨1994, 12, 31⟩ } .ja ⟨1994, 12, 20⟩ = none := by
  decide

/-- **30 Tage Sofortschutz kosten bei 365 Euro im Jahr 30 Euro.** Reste unter einem Cent fallen weg. -/
theorem versvg_sofortschutz_praemie :
    praemieSofortschutz 36500 30 = 3000 ∧ praemieSofortschutz 36500 0 = 0 ∧ praemieSofortschutz 20000 21 = 1150 := by decide

/-- **Frauen und Männer zahlen gleich viel.** Auch der Ausschluss einer nötigen Geschlechtsangleichung ist verboten, die Frist für kosmetische Operationen nicht. Bei anderen Regeln, die für alle gleich gelten, kommt es darauf an, ob sie ein Geschlecht mittelbar benachteiligen: offen. -/
theorem versvg_geschlecht :
    let t : Datum := ⟨2026, 1, 1⟩
    geschlechtVerboten t .nein .nachGeschlecht = some .ja ∧
    geschlechtVerboten t .ja .nachGeschlecht = some .nein ∧
    geschlechtVerboten t .nein (.ohneAngleichung true) = some .ja ∧
    geschlechtVerboten t .nein (.ohneAngleichung false) = some .offen ∧
    geschlechtVerboten t .nein .fristKosmetischeOperation = some .nein ∧
    geschlechtVerboten t .nein .fuerAlleGleich = some .offen ∧ geschlechtVerboten t .ja .fuerAlleGleich = some .nein ∧
    geschlechtVerboten ⟨2012, 12, 21⟩ .nein .nachGeschlecht = some .ja ∧
    geschlechtVerboten ⟨2012, 12, 20⟩ .nein .nachGeschlecht = none := by
  decide

/-- **Ein Nein ist nur erlaubt, wenn auch mit Zuschlag oder Ausschluss kein brauchbarer Vertrag möglich ist,** oder wenn die Behinderung nicht der Grund war. -/
theorem versvg_behinderung :
    let t : Datum := ⟨2026, 1, 1⟩
    ablehnungErlaubt t .ja .ja .nein .nein = some .nein ∧
    ablehnungErlaubt t .ja .nein .ja .ja = some .nein ∧
    ablehnungErlaubt t .ja .nein .ja .nein = some .ja ∧
    ablehnungErlaubt t .ja .nein .nein .ja = some .ja ∧
    ablehnungErlaubt t .ja .nein .offen .ja = some .offen ∧
    ablehnungErlaubt t .nein .ja .ja .ja = some .ja ∧
    ablehnungErlaubt ⟨2013, 1, 1⟩ .ja .ja .nein .nein = some .nein ∧
    ablehnungErlaubt ⟨2012, 12, 31⟩ .ja .ja .nein .nein = none := by
  decide

/-- **Der Zuschlag darf nicht höher sein als errechnet** und setzt eine wesentlich höhere Gefahr voraus, in einem Zweig, in dem die Gesundheit zählt. -/
theorem versvg_zuschlag :
    let t : Datum := ⟨2026, 1, 1⟩
    zuschlagErlaubt t .ja .ja 1200 1200 = some .ja ∧
    zuschlagErlaubt t .ja .ja 1201 1200 = some .nein ∧
    zuschlagErlaubt t .nein .ja 1200 1200 = some .nein ∧
    zuschlagErlaubt t .ja .nein 1200 1200 = some .nein ∧
    zuschlagErlaubt t .nein .nein 0 0 = some .ja ∧
    zuschlagErlaubt ⟨2013, 1, 1⟩ .ja .ja 1200 1200 = some .ja ∧
    zuschlagErlaubt ⟨2012, 12, 31⟩ .ja .ja 1200 1200 = none := by
  decide

/-- **Der Versicherer muss Daten, Rechnung und Gründe schriftlich ausweisen.** Ohne gute Statistik muss er die Gefahr medizinisch begründen, wenn man es verlangt. -/
theorem versvg_offenlegung :
    offengelegt ⟨true, true, false, false, true⟩ = true ∧ offengelegt ⟨true, false, true, false, true⟩ = false ∧
    offengelegt ⟨true, false, true, true, true⟩ = true ∧ offengelegt ⟨true, false, false, false, true⟩ = true ∧
    offengelegt ⟨true, true, false, false, false⟩ = false ∧ offengelegt ⟨false, true, false, false, true⟩ = false := by
  decide

/-- **Wer vom Schaden weiß, bekommt nichts.** Nach der jüngeren Rechtsprechung anders, wenn das so vereinbart ist, oder wenn der Schaden erst nach dem Antrag eintrat und der Versicherer davon wusste oder rückwirkend auf den Tag des Antrags annahm. Lag der Schaden schon vor dem Antrag und wussten es beide, ist es offen. -/
theorem versvg_rueckwaerts :
    let r : Rueckwaerts := ⟨false, false, false, false⟩
    leistungsfrei .abdingbar .nichts r = .nein ∧ leistungsfrei .zwingend .nichts r = .nein ∧
    leistungsfrei .abdingbar .beimAntrag r = .ja ∧ leistungsfrei .abdingbar .nachAntrag r = .ja ∧
    leistungsfrei .abdingbar .beimAntrag { r with ausdruecklich := true } = .nein ∧
    leistungsfrei .zwingend .beimAntrag { r with ausdruecklich := true } = .ja ∧
    leistungsfrei .abdingbar .beimAntrag { r with versichererWusste := true } = .offen ∧
    leistungsfrei .abdingbar .nachAntrag { r with versichererWusste := true } = .nein ∧
    leistungsfrei .abdingbar .beimAntrag { r with versichererWusste := true, ausdruecklich := true } = .nein ∧
    leistungsfrei .zwingend .beimAntrag { r with versichererWusste := true } = .ja ∧
    leistungsfrei .abdingbar .nachAntrag { r with aufAntragstag := true } = .nein ∧
    leistungsfrei .zwingend .nachAntrag { r with aufAntragstag := true } = .ja ∧
    leistungsfrei .abdingbar .beimAntrag { r with aufAntragstag := true } = .ja ∧
    leistungsfrei .zwingend .beimAntrag { r with verzichtet := true } = .nein := by
  decide

/-- **Ein ahnungsloser Vertreter hilft nicht,** wenn der Vertretene vom Schaden wusste, und umgekehrt. -/
theorem versvg_rueckwaerts_wissen :
    wissenMitVertreter .nichts .beimAntrag = .beimAntrag ∧ wissenMitVertreter .beimAntrag .nichts = .beimAntrag ∧
    wissenMitVertreter .nachAntrag .beimAntrag = .beimAntrag ∧ wissenMitVertreter .nichts .nachAntrag = .nachAntrag ∧
    wissenMitVertreter .nachAntrag .nichts = .nachAntrag ∧ wissenMitVertreter .nichts .nichts = .nichts := by
  decide

/-- **Keine Prämie für ein Risiko, von dem der Versicherer weiß, dass es nicht mehr eintreten kann.** Wusste nur der Kunde vom Schaden, war die Prämie bis Ende 1994 zu zahlen; seither sagt § 2 dazu nichts. Wussten es beide, gibt es nach der älteren Ansicht weder Leistung noch Prämie; nach der jüngeren ist die Prämie nicht geregelt. -/
theorem versvg_rueckwaerts_praemie :
    praemieRueckwaerts .abdingbar ⟨2026, 1, 1⟩ true false false = some .ausgeschlossen ∧
    praemieRueckwaerts .abdingbar ⟨2026, 1, 1⟩ false false false = some .besteht ∧
    praemieRueckwaerts .zwingend ⟨2026, 1, 1⟩ false true true = some .ausgeschlossen ∧
    praemieRueckwaerts .abdingbar ⟨2026, 1, 1⟩ false true true = some .nichtGeregelt ∧
    praemieRueckwaerts .zwingend ⟨1995, 1, 1⟩ false true false = some .nichtGeregelt ∧
    praemieRueckwaerts .abdingbar ⟨1995, 1, 1⟩ false true false = some .nichtGeregelt ∧
    praemieRueckwaerts .abdingbar ⟨1994, 12, 31⟩ false true false = some .besteht ∧
    praemieRueckwaerts .abdingbar ⟨1959, 4, 6⟩ false false false = some .besteht ∧
    praemieRueckwaerts .abdingbar ⟨1959, 4, 5⟩ false false false = none := by
  decide

end AustrianLawLean.VersVG.Abschluss
