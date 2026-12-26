import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Wohnbauförderungsgesetz 1991: Förderungswerber, Eigenmittel, begünstigte Personen (§§ 6, 7, 17, 17a, 18 TWFG 1991)

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer 20000205), Fassung vom 14. Dezember 2026
(zuletzt geändert durch LGBl. Nr. 51/2026). Die Dokumentnummern der zitierten Bestimmungen:
§ 6 (`LTI40051021`), § 7 (`LTI40006180`), § 17 (`LTI40051022`), § 17a (`LTI40051023`), § 18 (`LTI40033766`).
Abgekürzt: TWFG 1991. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 7 (`LTI40006180`):** „Eine Förderung für die Errichtung oder für den Ersterwerb von Wohnhäusern und von Wohnungen in
  verdichteter Bauweise oder für die Errichtung eines Wohnheimes darf nur gewährt werden, wenn der Förderungswerber bzw. der
  zukünftige Eigentümer Eigenmittel aufbringt. Bei Eigenheimen, bei Vorhaben im Rahmen des Mietwohnbaues sowie bei Vorhaben, die
  unter Zugrundelegung eines Bestandvertrages durch Leasing finanziert werden, entfällt das Erfordernis der Aufbringung von
  Eigenmitteln.“
* **§ 17 Abs 1 (`LTI40051022`):** „Der Förderungswerber um einen Förderungskredit muss Eigentümer oder Bauberechtigter des
  Baugrundstückes sein, wobei das Baurecht auf mindestens 50 Jahre bestellt sein muss.“
* **§ 17 Abs 2 lit a (`LTI40051022`):** „Förderungskredite dürfen nur gewährt werden: a) volljährigen und entscheidungsfähigen
  österreichischen Staatsbürgern 1. für die Errichtung, den Erwerb und die Vergrößerung von Eigenheimen und Wohnungen, […]“
* **§ 17 Abs 2 lit a Z 2 bis 4 (`LTI40051022`, Fortsetzung des Auszugs):** „2. für die Sanierung von Eigenheimen und Wohnungen, wobei
  sanierte Eigenheime und Wohnungen auch an begünstigte Personen vermietet werden dürfen, 3. für die Errichtung und die Sanierung von
  Wohnheimen, wenn ein Bedarf gegeben ist und ein ordnungsgemäßer und wirtschaftlich gesicherter Betrieb erwartet werden kann, und 4. für
  förderbare Vorhaben im Sinn des dritten Abschnittes,“ (Ob der Mietwohnbau unter Z 4 fällt, ist hier nicht geprüft; siehe Lesarten.)
* **§ 17 Abs 4 (`LTI40051022`):** „Beihilfen dürfen nur gewährt werden: a) volljährigen und entscheidungsfähigen österreichischen
  Staatsbürgern und b) anderen volljährigen und entscheidungsfähigen natürlichen Personen, die seit mindestens fünf Jahren in
  Tirol ihren Hauptwohnsitz haben.“
* **§ 17a Abs 1 (`LTI40051023`, Auszug):** „Für den Geltungsbereich dieses Gesetzes sind den österreichischen Staatsbürgern
  gleichgestellt: a) volljährige und entscheidungsfähige Unionsbürger und Staatsangehörige anderer Vertragsstaaten des
  EWR-Abkommens und der Schweiz, […] c) volljährige und entscheidungsfähige Personen, die über einen Aufenthaltstitel „Artikel 50
  EUV“ […] verfügen, d) […] denen […] Asyl gewährt wurde, e) volljährige und entscheidungsfähige Ehegatten oder eingetragene
  Partner, die gemeinsam […] um die Gewährung einer Förderung ansuchen.“ Die Angehörigen nach lit b sind hier nicht aufgeführt.
* **§ 18 Abs 1 (`LTI40033766`, Auszug):** „Natürlichen Personen wird eine Förderung für die von ihnen selbst zu benützende Wohnung
  nur gewährt, wenn sie im Zeitpunkt der Einbringung des Förderungsansuchens oder der Erteilung der Zusicherung begünstigte
  Personen sind.“
* **§ 18 Abs 2 (`LTI40033766`):** „Begünstigt ist eine Person, a) wenn sie die Absicht hat, ausschließlich die für den
  Eigenbedarf bestimmte geförderte Wohnung zur Befriedigung ihres regelmäßigen Wohnbedürfnisses zu verwenden, und b) wenn ihr
  jährliches Einkommen bzw. das Familieneinkommen die in den Richtlinien nach § 35 festgelegte Höhe nicht übersteigt und die
  Wohnung unter Ausschöpfung aller Förderungsmöglichkeiten für sie finanzierbar ist.“
* **§ 18 Abs 3 (`LTI40033766`, Auszug):** Natürliche Personen erhalten eine Förderung für Errichtung oder Erwerb eines Eigenheimes
  oder einer Wohnung nur, wenn sie sich verpflichten, ihr Eigentums- oder Nutzungsrecht an der bisher zur Befriedigung ihres
  regelmäßigen Wohnbedürfnisses verwendeten Wohnung binnen sechs Monaten nach dem Bezug der geförderten Wohnung aufzugeben.
  Ausnahmen sind „insbesondere“ zulässig (Aufzählung nicht im Modell).
* **§ 6 Abs 1 (`LTI40051021`, Auszug):** Förderung für Errichtung und Ersterwerb nur, wenn der Gesamtpreis angemessen ist, die
  Gestaltung zeitgemäßen Wohnbedürfnissen entspricht und bei mehr als zwei Wohnungen qualitätsvoll ist. Das Modell prüft das
  nicht (siehe Nicht modelliert).

## Rechtsprechung

Abgefragt (14. 12. 2026): `ris.py judikatur` mit den Suchworten Wohnbauförderungsgesetz 1991 Tirol beim `Vwgh` (ein
Treffer: VwGH 2005/16/0509, ECLI:AT:VWGH:2005:2003160509.X03, zu einer Grunderwerbsteuer-Befreiung nach „WFG Tir 1991 § 3“)
und mit den Suchworten Wohnbauförderung Eigenmittel Förderungskredit beim `Lvwg` (kein Treffer). Der Treffer betrifft § 3 und nicht die hier
modellierten §§ 7, 17 und 18; er ist deshalb kein Rechtsprechungssatz zu dieser Datei. Ob die Eigenmittel nach § 7 oder das
Baurecht von 50 Jahren nach § 17 Abs 1 im Einzelfall anders gesehen werden, ist nicht abgefragt.

## Befunde

* **Ein Förderungskredit braucht Grund oder ein langes Baurecht** (`kredit_ohne_grund_nein`): § 17 Abs 1 verlangt Eigentum oder
  ein Baurecht von mindestens 50 Jahren. Ein kürzeres Baurecht ist ein feststehender Mangel (`nein`), keine Wertung.
* **Eigenmittel: § 7 Satz 1 verlangt sie bei verdichteter Bauweise und bei der Errichtung eines Wohnheimes, Satz 2 nimmt Eigenheime,
  Mietwohnbau und Leasing aus** (`eigenmittel_pflicht`, `eigenmittel_entfaellt`, `eigenmittel_ja_im_modell`): Das Modell gibt
  `eigenmittelNoetig = ja` nur für die Wohnung in verdichteter Bauweise und die Errichtung eines Wohnheimes, jeweils ohne Leasing; für
  Eigenheim, Mietwohnbau und Leasing `nein`. Zwei Fälle lässt der Text offen und das Modell auch: das ‚Wohnhaus‘ (nicht Eigenheim, nicht
  verdichtet; ob ‚in verdichteter Bauweise‘ nur die Wohnungen oder auch die Wohnhäuser betrifft) und der Ersterwerb eines Wohnheimes (Satz 1
  nennt nur die Errichtung); dort ist das Ergebnis `offen` (`eigenmittel_offene_faelle`), und fehlende Eigenmittel ergeben nicht `nein`,
  sondern `offen`. Bei der Sanierung wird die Pflicht im Modell nicht geprüft.
* **Natürliche Personen brauchen die Staatsbürgerschaft oder eine Gleichstellung nach § 17a** (`ohne_staatsbuerger_nein`):
  Bei Förderungskrediten für natürliche Personen ist das bei Eigenheimen, Wohnungen und Wohnheimen (Z 1 bis 3) und der Sanierung
  ein feststehender Ausschluss, weil § 17 Abs 2 lit a sie den österreichischen Staatsbürgern vorbehält (Wortlaut oben). Für den
  Mietwohnbau natürlicher Personen ist das eine Lesart (Z 4 ‚förderbare Vorhaben im Sinn des dritten Abschnittes‘ wurde nicht
  geprüft). Die Gleichstellung ist als Tatsache eingegeben, nicht aus § 17a ausgerechnet.
* **Die Begünstigung gilt nur für natürliche Personen und nur für die von ihnen selbst zu benützende Wohnung**
  (`sonstiger_beguenstigung_unerheblich`, `beguenstigung_nur_selbstgenutzt`): § 18 Abs 1 verlangt sie für ‚natürliche Personen‘
  und ‚die von ihnen selbst zu benützende Wohnung‘; für sonstige Werber und für eine natürliche Person, die nicht selbst nutzt (etwa
  Mietwohnbau), ist sie unerheblich und das Ergebnis hängt nicht an der Wertung. Ohne feststehenden Ausschluss ist es dort `offen`, weil das
  Modell die Zuordnung der Vorhaben nach § 17 Abs 2 lit b bis h und Z 4 nicht kennt.
* **Begünstigung ist eine Richtlinienfrage** (`beguenstigung_offen_bleibt`, `beguenstigung_beide_noetig`): Die Einkommensgrenze steht nicht im
  Gesetz, sondern in den Richtlinien nach § 35. Das Modell fragt die zwei Merkmale von § 18 Abs 2 getrennt ab (lit a Absicht, lit b Einkommen
  und Finanzierbarkeit). Ist eines `offen` (und keines `nein`), bleibt das Ergebnis `offen`; ist eines `nein`, ist es `nein`.

## Nicht modelliert

* Die Richtlinien nach § 35 (Einkommensgrenzen, Förderhöhe, Annuitätensätze): nur als Wertung der Begünstigung abgefragt.
* § 6 Abs 1 bis 5 (Angemessenheit des Gesamtpreises, Gestaltung, Finanzierungssicherung, Kreditbedingungen): nicht modelliert.
* Die Gleichstellung nach § 17a im Einzelnen (Abs 1 lit a bis e, Abs 2 für Gesellschaften): Die Gleichstellung ist eine
  Tatsache im Modell (`staatsbuergerOderGleichgestellt`).
* Die Sanierung (§ 6 Abs 3) mit Zuschüssen und Annuitätenzuschüssen: nicht modelliert, nur Errichtung und Ersterwerb.
* Die Ausnahmen nach § 18 Abs 3 (berufliche Gründe, volljährige Verwandte) und die Pflicht zur Aufgabe anderer Wohnungen:
  nicht modelliert.
* § 17 Abs 2 lit b bis h (Gemeinden, Bauvereinigungen, Körperschaften): Das Modell kennt nur natürliche Personen und
  sonstige Werber (`sonstige`), keine Unterscheidung nach lit b bis h.
* Volljährigkeit und Entscheidungsfähigkeit der Person (§ 17 Abs 2 lit a, Ausnahme nach Abs 6): nicht modelliert, auch nicht als Feld.
* Die Finanzierbarkeit nach § 18 Abs 2 lit b steht mit dem Einkommen in einer Wertung (`einkommenFinanzierbar`); sie ist eine Wertung je
  Satzteil, nicht je Begriff.
* Zuschüsse und Beihilfen (§ 17 Abs 3 und 4): `ergebnis` und `feststehendAusgeschlossen` gelten nur für den Förderungskredit
  (auch bei `istErrichtungOderErsterwerb = false`, dort gilt weiter § 17 Abs 2 lit a Z 2 für Sanierungskredite).
* § 17 Abs 4 (Beihilfen): hier nicht; siehe `TirWFG.Beihilfe`, zur Gleichstellung `TirWFG.Gleichstellung`.
* Der Wohnheim-Ersterwerb ist nicht entschieden (`eigenmittelNoetig` ist dort `offen`), nicht `nein` und nicht `ja`; ebenso das ‚Wohnhaus‘
  (siehe Befunde).

## Lesarten

* **Lesart: `eigenheim` und `verdichteteWohnung` schließen sich aus.** § 17 Abs 2 lit d Z 1 kennt ‚Eigenheime in verdichteter Bauweise‘,
  § 7 Satz 1 nennt Wohnungen in verdichteter Bauweise, Satz 2 nimmt Eigenheime aus. Das Modell ordnet ein Eigenheim in verdichteter
  Bauweise unter `eigenheim` ein (keine Eigenmittel, `eigenmittel_pflicht`); ob § 7 das trägt, lässt der Wortlaut offen.
* **Lesart: Ein Wohnhaus, das weder Eigenheim noch Wohnung in verdichteter Bauweise ist (`wohnhaus`), ist offen.** § 7 Satz 1 lautet
  „Wohnhäusern und von Wohnungen in verdichteter Bauweise“; die Wiederholung von „von“ spricht dafür, dass ‚in verdichteter Bauweise‘ nur die
  Wohnungen betrifft (dann brauchen alle Wohnhäuser Eigenmittel), der Text schließt die andere Lesart (nur verdichtete Wohnhäuser) nicht aus.
  Das Modell entscheidet das nicht.

* **Lesart: Die Gleichstellung ist als Tatsache angenommen.** Ob eine Person nach § 17a gleichgestellt ist, muss im
  Einzelfall geprüft werden. Das Modell nimmt das Ergebnis als gegeben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 17, 17a, 18 TWFG 1991 | `ergebnis`, `eigenmittel_pflicht`, `baurecht_grenze`

namespace AustrianLawLean.TirWFG.Foerderungswerber

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer den Förderungskredit beantragt (§ 17 Abs 2): natürliche Person oder sonstiger Werber (Gemeinde, Bauvereinigung,
    Körperschaft, Bauträger). Die Unterscheidung in § 17 Abs 2 lit b bis h ist nicht modelliert. -/
inductive Werber where
  /-- § 17 Abs 2 lit a: volljährige natürliche Person (für Eigenheime und Wohnungen nur mit Staatsbürgerschaft). -/
  | natuerlichePerson
  /-- § 17 Abs 2 lit b bis h: Gemeinden, Bauvereinigungen, Körperschaften und sonstige Bauträger. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Was gebaut oder erworben wird (§ 7 und § 17 Abs 2 lit a). -/
inductive Vorhaben where
  /-- Eigenheim: § 7 Satz 2 befreit von Eigenmitteln. -/
  | eigenheim
  /-- Errichtung oder Ersterwerb eines Wohnhauses oder einer Wohnung in verdichteter Bauweise: § 7 Satz 1, Eigenmittel nötig. -/
  | verdichteteWohnung
  /-- Mietwohnbau: § 7 Satz 2 befreit von Eigenmitteln. -/
  | mietwohnbau
  /-- Wohnhaus, das weder Eigenheim noch Wohnung in verdichteter Bauweise ist: ob § 7 Satz 1 hier Eigenmittel verlangt, ist eine offene
      Lesart (siehe Kopf, Lesarten). -/
  | wohnhaus
  /-- Wohnheim: bei der Errichtung verlangt § 7 Satz 1 Eigenmittel; der Ersterwerb eines Wohnheimes steht nicht im Text und ist offen. -/
  | wohnheim
  deriving DecidableEq, Repr

/-- Ein Förderfall. Alle Tatsachen sind Pflichtfelder ohne Voreinstellung.
    `istErrichtungOderErsterwerb` unterscheidet von der Sanierung, für die § 7 nicht gilt; `ersterwerb` unterscheidet dort den Ersterwerb von
    der Errichtung. `absichtEigenbedarf` und `einkommenFinanzierbar` sind Wertungen, weil die Einkommensgrenze in den Richtlinien nach § 35
    steht und das Modell sie nicht kennt. -/
structure Fall where
  werber : Werber
  vorhaben : Vorhaben
  istErrichtungOderErsterwerb : Bool
  /-- Nur maßgebend bei `istErrichtungOderErsterwerb`: Es handelt sich um den Ersterwerb (nicht die Errichtung). -/
  ersterwerb : Bool
  /-- § 18 Abs 1: Die Wohnung wird von der natürlichen Person selbst benützt (Tatsache). -/
  selbstGenutzt : Bool
  baugrundEigentum : Bool
  baurechtJahre : Nat
  staatsbuergerOderGleichgestellt : Bool
  eigenmittelAufgebracht : Bool
  leasing : Bool
  /-- § 18 Abs 2 lit a: Absicht, ausschließlich die für den Eigenbedarf bestimmte geförderte Wohnung zur Befriedigung des regelmäßigen
      Wohnbedürfnisses zu verwenden. Wertung. -/
  absichtEigenbedarf : Wertung
  /-- § 18 Abs 2 lit b: Einkommen innerhalb der Richtlinien nach § 35 und Finanzierbarkeit der Wohnung. Wertung (Richtlinienfrage). -/
  einkommenFinanzierbar : Wertung
  deriving Repr

/-- § 17 Abs 1: Eigentum am Baugrundstück oder Baurecht von mindestens 50 Jahren. -/
def grundstueckOk (f : Fall) : Bool :=
  f.baugrundEigentum || decide (50 ≤ f.baurechtJahre)

/-- § 7 Satz 1 und 2: Werden Eigenmittel verlangt? `nein` bei Sanierung, bei Leasing und für Eigenheim und Mietwohnbau (Satz 2). `ja` für die
    Errichtung oder den Ersterwerb einer Wohnung in verdichteter Bauweise und für die Errichtung eines Wohnheimes. `offen` für das Wohnhaus
    (nicht Eigenheim, nicht verdichtet) und für den Ersterwerb eines Wohnheimes: Der Text lässt beides offen (siehe Kopf, Lesarten). -/
def eigenmittelNoetig (f : Fall) : Wertung :=
  if !f.istErrichtungOderErsterwerb || f.leasing then .nein
  else
    match f.vorhaben with
    | .verdichteteWohnung => .ja
    | .eigenheim => .nein
    | .mietwohnbau => .nein
    | .wohnhaus => .offen
    | .wohnheim => if f.ersterwerb then .offen else .ja

/-- § 7: Fehlen nötige Eigenmittel, ist die Förderung ausgeschlossen (`ja`); bei offener Pflicht und fehlenden Eigenmitteln ist das `offen`. -/
def eigenmittelFehlt (f : Fall) : Wertung :=
  if f.eigenmittelAufgebracht then .nein else eigenmittelNoetig f

/-- § 17 Abs 2 lit a: Für einen Förderungskredit an natürliche Personen (Eigenheime und Wohnungen) braucht es die
    Staatsbürgerschaft oder eine Gleichstellung nach § 17a. -/
def staatsbuergerFehlt (f : Fall) : Bool :=
  match f.werber with
  | .natuerlichePerson => !f.staatsbuergerOderGleichgestellt
  | _ => false

/-- Feststehende Ausschlüsse für den Förderungskredit (§ 17 Abs 1, § 17 Abs 2 lit a, § 7). Sie gehen jeder Wertung vor. -/
def feststehendAusgeschlossen (f : Fall) : Bool :=
  !grundstueckOk f || staatsbuergerFehlt f || eigenmittelFehlt f == .ja

/-- § 18 Abs 2: Begünstigt ist, wer die Absicht (lit a) hat und dessen Einkommen und Finanzierbarkeit (lit b) stimmen. -/
def beguenstigt (f : Fall) : Wertung :=
  Wertung.und f.absichtEigenbedarf f.einkommenFinanzierbar

/-- Ergebnis für die Förderung nach den hier modellierten Voraussetzungen. Feststehende Ausschlüsse ergeben `nein`, bevor die
    Begünstigung (eine Richtlinienfrage) zählt (`feststehend schlägt offen`). Erfüllt der Fall alle modellierten Voraussetzungen
    und ist die Begünstigung `ja`, ist das Ergebnis `ja`. Die übrigen Voraussetzungen des § 6 und die Richtlinien sind nicht
    geprüft, ein `ja` heißt also nur, dass die hier modellierten Mindestvoraussetzungen erfüllt sind. **Annahmen:** Volljährigkeit und
    Entscheidungsfähigkeit (§ 17 Abs 2 lit a, Abs 6) und die Verpflichtung zur Aufgabe der bisherigen Wohnung (§ 18 Abs 3) gelten als
    gegeben. Die Begünstigung nach § 18 Abs 1 gilt nur für natürliche Personen und nur für die von ihnen selbst zu benützende Wohnung
    (`selbstGenutzt`); sonst ist sie unerheblich. Für sonstige Werber und für natürliche Personen, die nicht selbst nutzen, ist das Ergebnis
    ohne feststehenden Ausschluss `offen`, weil § 17 Abs 2 lit b bis h und Z 4 jedem von ihnen nur bestimmte Vorhaben erlauben und das Modell
    diese Zuordnung nicht kennt (nicht modelliert heißt nicht `ja`). Sind Eigenmittel nach § 7 offen verlangt und fehlen, ist das Ergebnis
    höchstens `offen`. Nur für den Förderungskredit (§ 17 Abs 2), nicht für Beihilfen und Zuschüsse. -/
def ergebnis (f : Fall) : Wertung :=
  if feststehendAusgeschlossen f then .nein
  else
    Wertung.und
      (match f.werber with
        | .sonstiger => .offen
        | .natuerlichePerson => if f.selbstGenutzt then beguenstigt f else .offen)
      (Wertung.nicht (eigenmittelFehlt f))

/-! ## Beispiele (Nicht-Leerheit, beide Seiten der Grenzen) -/

/-- Eine natürliche Person baut ein Eigenheim auf eigenem Grund, österreichische Staatsbürgerin, nach den Richtlinien begünstigt. -/
def beispielEigenheim : Fall :=
  { werber := .natuerlichePerson, vorhaben := .eigenheim, istErrichtungOderErsterwerb := true, ersterwerb := false,
    selbstGenutzt := true, baugrundEigentum := true, baurechtJahre := 0, staatsbuergerOderGleichgestellt := true,
    eigenmittelAufgebracht := false, leasing := false, absichtEigenbedarf := .ja, einkommenFinanzierbar := .ja }

/-- Eine Wohnung in verdichteter Bauweise ohne Eigenmittel: § 7 verlangt sie, das Vorhaben scheitert. -/
def beispielVerdichtetOhneEigenmittel : Fall :=
  { beispielEigenheim with vorhaben := .verdichteteWohnung, eigenmittelAufgebracht := false }

/-- Wie das vorige Beispiel, aber mit Eigenmitteln. -/
def beispielVerdichtetMitEigenmitteln : Fall :=
  { beispielVerdichtetOhneEigenmittel with eigenmittelAufgebracht := true }

/-- Ein Baurecht von 49 Jahren: knapp unter der Grenze von § 17 Abs 1. -/
def beispielBaurecht49 : Fall :=
  { beispielEigenheim with baugrundEigentum := false, baurechtJahre := 49 }

/-- Ein Baurecht von genau 50 Jahren: die Grenze wird erreicht. -/
def beispielBaurecht50 : Fall :=
  { beispielBaurecht49 with baurechtJahre := 50 }

/-- Ein Eigenheim, der Mietwohnbau und das Leasing befreien von Eigenmitteln. -/
def beispielMietwohnbauOhneEigenmittel : Fall :=
  { beispielEigenheim with
    vorhaben := .mietwohnbau,
    eigenmittelAufgebracht := false }

/-- Ausländische Person ohne Gleichstellung, Eigenheim: § 17 Abs 2 lit a schließt sie aus. -/
def beispielOhneStaatsbuerger : Fall :=
  { beispielEigenheim with staatsbuergerOderGleichgestellt := false }

/-- Sanierung (kein Errichten, kein Ersterwerb): § 7 verlangt keine Eigenmittel. -/
def beispielSanierung : Fall :=
  { beispielVerdichtetOhneEigenmittel with istErrichtungOderErsterwerb := false }

/-- Gemeinde als Werber mit offener Begünstigung: § 18 Abs 1 gilt nur für natürliche Personen. -/
def beispielSonstigerOffen : Fall :=
  { beispielEigenheim with werber := .sonstiger, einkommenFinanzierbar := .offen }

/-- Begünstigung offen (Richtlinienfrage), alle anderen Voraussetzungen erfüllt. -/
def beispielBeguenstigungOffen : Fall :=
  { beispielEigenheim with einkommenFinanzierbar := .offen }

/-- Begünstigung verneint (Einkommen über den Richtlinien), alle anderen Voraussetzungen erfüllt. -/
def beispielBeguenstigtNein : Fall :=
  { beispielEigenheim with einkommenFinanzierbar := .nein }

/-! ## Sätze -/

/-- Nicht-Leerheit der Ausgänge: `ja`, `nein` und `offen` kommen je vor; eine verneinte Begünstigung ergibt `nein`. -/
theorem beispiele_erreichen_alle_ausgaenge :
    ergebnis beispielEigenheim = .ja ∧ ergebnis beispielOhneStaatsbuerger = .nein ∧
      ergebnis beispielBeguenstigungOffen = .offen ∧ ergebnis beispielBeguenstigtNein = .nein := by
  decide

/-- § 17 Abs 1: Ohne Eigentum und mit einem Baurecht von weniger als 50 Jahren gibt es keinen Förderungskredit, egal wie die
    Begünstigung ausfällt. -/
theorem kredit_ohne_grund_nein (f : Fall) (h1 : f.baugrundEigentum = false) (h2 : f.baurechtJahre < 50) :
    ergebnis f = .nein := by
  unfold ergebnis feststehendAusgeschlossen grundstueckOk
  have hk : (decide (50 ≤ f.baurechtJahre)) = false := by
    simp only [decide_eq_false_iff_not, Nat.not_le]
    exact h2
  simp [h1, hk]

/-- Grenze § 17 Abs 1: Mit genau 50 Jahren Baurecht ist die Grundstücksbedingung erfüllt. -/
theorem baurecht_grenze : grundstueckOk beispielBaurecht50 = true ∧ grundstueckOk beispielBaurecht49 = false := by
  decide

/-- § 7: Eigenmittel werden bei verdichteter Wohnung verlangt (`ja`), bei Eigenheim und Mietwohnbau nicht (`nein`). -/
theorem eigenmittel_pflicht :
    eigenmittelNoetig beispielVerdichtetOhneEigenmittel = .ja ∧
      eigenmittelNoetig beispielEigenheim = .nein ∧
      eigenmittelNoetig beispielMietwohnbauOhneEigenmittel = .nein := by
  decide

/-- § 7 Satz 2: Bei Eigenheimen, im Mietwohnbau und bei Leasing entfällt das Erfordernis, für jeden Fall. -/
theorem eigenmittel_entfaellt (f : Fall) (h : f.vorhaben = .eigenheim ∨ f.vorhaben = .mietwohnbau ∨ f.leasing = true) :
    eigenmittelNoetig f = .nein := by
  unfold eigenmittelNoetig
  rcases h with h | h | h <;> simp [h]

/-- Die zwei Fälle, die § 7 offen lässt, bleiben `offen` (Wohnhaus; Ersterwerb eines Wohnheimes), und fehlende Eigenmittel ergeben dort
    nicht `nein`, sondern `offen`; mit Eigenmitteln ist die Pflicht erfüllt. -/
theorem eigenmittel_offene_faelle :
    eigenmittelNoetig { beispielVerdichtetOhneEigenmittel with vorhaben := .wohnhaus } = .offen ∧
    eigenmittelNoetig { beispielVerdichtetOhneEigenmittel with vorhaben := .wohnheim, ersterwerb := true } = .offen ∧
    ergebnis { beispielVerdichtetOhneEigenmittel with vorhaben := .wohnhaus } = .offen ∧
    ergebnis { beispielVerdichtetOhneEigenmittel with vorhaben := .wohnheim, ersterwerb := true } = .offen ∧
    ergebnis { beispielVerdichtetOhneEigenmittel with vorhaben := .wohnhaus, eigenmittelAufgebracht := true } = .ja := by
  decide

/-- § 7 Satz 1: Eine verdichtete Wohnung ohne Eigenmittel bekommt keine Förderung (`nein`), mit Eigenmitteln bleibt es bei
    der Begünstigung. Die Grenze liegt bei der Eigenmittelpflicht selbst. -/
theorem verdichtet_ohne_eigenmittel_nein :
    ergebnis beispielVerdichtetOhneEigenmittel = .nein ∧ ergebnis beispielVerdichtetMitEigenmitteln = .ja := by
  decide

/-- § 17 Abs 2 lit a: Eine natürliche Person ohne Staatsbürgerschaft oder Gleichstellung bekommt für ein Eigenheim keinen
    Förderungskredit, unabhängig von der Begünstigung (`feststehend schlägt offen`). -/
theorem ohne_staatsbuerger_nein (f : Fall) (h1 : f.werber = .natuerlichePerson)
    (h3 : f.staatsbuergerOderGleichgestellt = false) : ergebnis f = .nein := by
  unfold ergebnis feststehendAusgeschlossen staatsbuergerFehlt
  simp [h1, h3]

/-- Sanierung ohne Eigenmittel: nicht nötig. Sonstiger Werber mit offener oder verneinter Begünstigung: `offen` (§ 17 Abs 2 lit b
    bis h nicht modelliert), nicht `nein`. -/
theorem sanierung_und_sonstiger :
    eigenmittelNoetig beispielSanierung = .nein ∧ ergebnis beispielSonstigerOffen = .offen ∧
      ergebnis { beispielSonstigerOffen with einkommenFinanzierbar := .nein } = .offen := by
  decide

/-- § 7 Satz 1 und 2: Die Errichtung eines Wohnheimes braucht Eigenmittel, Leasing befreit auch die verdichtete Wohnung. -/
theorem eigenmittel_ausnahmen :
    eigenmittelNoetig { beispielVerdichtetOhneEigenmittel with vorhaben := .wohnheim } = .ja ∧
      eigenmittelNoetig { beispielVerdichtetOhneEigenmittel with leasing := true } = .nein := by
  decide

/-- Lesart zu § 18 Abs 2 lit b: Ist die Begünstigung offen (und keines der Merkmale verneint), bleibt das Ergebnis offen, wenn alle
    modellierten Voraussetzungen erfüllt sind. Das Modell entscheidet die Richtlinie nicht. -/
theorem beguenstigung_offen_bleibt (f : Fall) (hw : f.werber = .natuerlichePerson) (hs : f.selbstGenutzt = true)
    (h : beguenstigt f = .offen) (hg : grundstueckOk f = true) (hst : staatsbuergerFehlt f = false)
    (he : eigenmittelFehlt f = .nein) : ergebnis f = .offen := by
  unfold ergebnis feststehendAusgeschlossen
  simp [hg, hst, he, h, hw, hs, Wertung.und, Wertung.nicht]

/-- § 18 Abs 2: Beide Merkmale der Begünstigung sind nötig: ist die Absicht (lit a) verneint, ist das Ergebnis `nein`, auch bei
    eingehaltenem Einkommen; ist das Einkommen (lit b) offen, bleibt es offen; ist es verneint, `nein`. -/
theorem beguenstigung_beide_noetig :
    ergebnis { beispielEigenheim with absichtEigenbedarf := .nein } = .nein ∧
    ergebnis { beispielEigenheim with absichtEigenbedarf := .offen } = .offen ∧
    ergebnis { beispielEigenheim with absichtEigenbedarf := .offen, einkommenFinanzierbar := .nein } = .nein ∧
    ergebnis { beispielEigenheim with einkommenFinanzierbar := .nein } = .nein := by
  decide

/-- § 18 Abs 1: Die Begünstigung gilt nur für die von der natürlichen Person selbst zu benützende Wohnung. Wird die Wohnung nicht selbst
    benützt (etwa Mietwohnbau), ändert die Wertung das Ergebnis nicht: Es bleibt ohne feststehenden Ausschluss `offen`. -/
theorem beguenstigung_nur_selbstgenutzt (f : Fall) (hw : f.werber = .natuerlichePerson) (hs : f.selbstGenutzt = false)
    (hf : feststehendAusgeschlossen f = false) (a b : Wertung) :
    ergebnis { f with absichtEigenbedarf := a, einkommenFinanzierbar := b } = .offen := by
  unfold ergebnis
  rw [show feststehendAusgeschlossen { f with absichtEigenbedarf := a, einkommenFinanzierbar := b } = false from hf]
  have hne : eigenmittelFehlt f ≠ .ja := by
    intro h
    simp [feststehendAusgeschlossen, h] at hf
  have hn : (eigenmittelFehlt { f with absichtEigenbedarf := a, einkommenFinanzierbar := b }) = eigenmittelFehlt f := rfl
  rw [hn]
  simp only [hw, hs]
  cases hh : eigenmittelFehlt f <;> simp_all [Wertung.und, Wertung.nicht]

/-- Beispiel zu `beguenstigung_nur_selbstgenutzt`: Ein Mietwohnbau einer natürlichen Person, nicht selbst genutzt, mit verneinter Begünstigung,
    ist `offen`, nicht `nein`. -/
example : ergebnis { beispielMietwohnbauOhneEigenmittel with selbstGenutzt := false, einkommenFinanzierbar := .nein } = .offen := by
  decide

/-- § 18 Abs 1: Bei einem sonstigen Werber ändert die Wertung das Ergebnis nicht, wenn kein feststehender Ausschluss vorliegt: Es bleibt
    `offen`, weil § 17 Abs 2 lit b bis h nicht modelliert ist. -/
theorem sonstiger_beguenstigung_unerheblich (f : Fall) (hw : f.werber = .sonstiger) (hf : feststehendAusgeschlossen f = false)
    (b : Wertung) : ergebnis { f with einkommenFinanzierbar := b } = .offen := by
  unfold ergebnis
  rw [show feststehendAusgeschlossen { f with einkommenFinanzierbar := b } = false from hf]
  have hne : eigenmittelFehlt f ≠ .ja := by
    intro h
    simp [feststehendAusgeschlossen, h] at hf
  have hn : (eigenmittelFehlt { f with einkommenFinanzierbar := b }) = eigenmittelFehlt f := rfl
  rw [hn]
  simp only [hw]
  cases hh : eigenmittelFehlt f <;> simp_all [Wertung.und, Wertung.nicht]

/-- Im Modell (nicht für jede Eingabe des Textes): `eigenmittelNoetig = ja` kommt nur bei Errichtung oder Ersterwerb ohne Leasing vor, und nur
    für die verdichtete Wohnung oder die Errichtung eines Wohnheimes (nicht für den Ersterwerb eines Wohnheimes). -/
theorem eigenmittel_ja_im_modell (f : Fall) (h : eigenmittelNoetig f = .ja) :
    f.istErrichtungOderErsterwerb = true ∧ f.leasing = false ∧
      (f.vorhaben = .verdichteteWohnung ∨ (f.vorhaben = .wohnheim ∧ f.ersterwerb = false)) := by
  unfold eigenmittelNoetig at h
  cases hi : f.istErrichtungOderErsterwerb <;> cases hl : f.leasing <;> cases hv : f.vorhaben <;> cases he : f.ersterwerb <;>
    simp_all

end AustrianLawLean.TirWFG.Foerderungswerber
