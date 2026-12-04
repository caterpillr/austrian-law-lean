/-!
# Obsorge und persönliche Kontakte (§§ 138, 177 bis 181, 187 ABGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. ABGB § 138 (`NOR40146725`), § 177 (`NOR40146789`),
§ 178 (`NOR40251856`), § 179 (`NOR40146791`), § 180 (`NOR40146792`), § 181 (`NOR40192990`),
§ 187 (`NOR40146799`).

Zitate:
* **§ 177 Abs 1 ABGB:** „Beide Elternteile sind mit der Obsorge betraut, wenn sie zum Zeitpunkt der
  Geburt des Kindes miteinander verheiratet sind. Gleiches gilt ab dem Zeitpunkt der Eheschließung, wenn
  sie einander nach der Geburt des Kindes heiraten.“
* **§ 177 Abs 2 Satz 1 und 2 ABGB:** „Sind die Eltern zum Zeitpunkt der Geburt des Kindes nicht
  miteinander verheiratet, so ist allein die Mutter mit der Obsorge betraut. Die Eltern können aber vor
  dem Standesbeamten persönlich und unter gleichzeitiger Anwesenheit nach einer Belehrung über die
  Rechtsfolgen einmalig bestimmen, dass sie beide mit der Obsorge betraut sind, sofern die Obsorge nicht
  bereits gerichtlich geregelt ist.“
* **§ 177 Abs 4 Satz 1 und 2 ABGB:** „Sind beide Elternteile mit der Obsorge betraut und leben sie nicht
  in häuslicher Gemeinschaft, so haben sie festzulegen, bei welchem Elternteil sich das Kind
  hauptsächlich aufhalten soll. Außerdem muss der Elternteil, in dessen Haushalt das Kind hauptsächlich
  betreut wird, vorbehaltlich des § 158 Abs. 2, mit der gesamten Obsorge betraut sein.“
* **§ 178 Abs 1 ABGB:** „Ist ein Elternteil, der mit der Obsorge für das Kind gemeinsam mit dem anderen
  Elternteil betraut war, gestorben, ist sein Aufenthalt seit mindestens sechs Monaten unbekannt, kann
  die Verbindung mit ihm nicht oder nur mit unverhältnismäßig großen Schwierigkeiten hergestellt werden
  oder ist ihm die Obsorge ganz oder teilweise entzogen, so ist der andere Elternteil insoweit allein mit
  der Obsorge betraut.“
* **§ 179 Abs 1 ABGB:** „Wird die Ehe oder die häusliche Gemeinschaft der Eltern aufgelöst, so bleibt die
  Obsorge beider Eltern aufrecht. Sie können jedoch vor Gericht eine Vereinbarung schließen, wonach ein
  Elternteil allein mit der Obsorge betraut wird oder die Obsorge eines Elternteils auf bestimmte
  Angelegenheiten beschränkt wird.“
* **§ 180 Abs 1 Satz 2 ABGB:** „Die Phase der vorläufigen elterlichen Verantwortung besteht darin, dass
  das Gericht einem mit der Obsorge betrauten Elternteil unter Aufrechterhaltung der bisherigen
  Obsorgeregelung für einen Zeitraum von sechs Monaten die hauptsächliche Betreuung des Kindes in seinem
  Haushalt aufträgt und dem anderen ein derart ausreichendes Kontaktrecht einräumt, dass er auch die
  Pflege und Erziehung des Kindes wahrnehmen kann.“
* **§ 181 Abs 1 Satz 1 und 2 ABGB:** „Gefährden die Eltern durch ihr Verhalten das Wohl des minderjährigen
  Kindes, so hat das Gericht, von wem immer es angerufen wird, die zur Sicherung des Wohles des Kindes
  nötigen Verfügungen zu treffen. Besonders darf das Gericht die Obsorge für das Kind ganz oder teilweise,
  auch gesetzlich vorgesehene Einwilligungs- und Zustimmungsrechte, entziehen.“
* **§ 187 Abs 1 Satz 1 ABGB:** „Das Kind und jeder Elternteil haben das Recht auf regelmäßige und den
  Bedürfnissen des Kindes entsprechende persönliche Kontakte.“
* **§ 187 Abs 2 ABGB:** „Das Gericht hat nötigenfalls die persönlichen Kontakte einzuschränken oder zu
  untersagen, insbesondere soweit dies aufgrund der Anwendung von Gewalt gegen das Kind oder eine wichtige
  Bezugsperson geboten erscheint oder der Elternteil, der mit dem minderjährigen Kind nicht im gemeinsamen
  Haushalt lebt, seine Verpflichtung aus § 159 nicht erfüllt.“
* **§ 138 Satz 1 ABGB:** „In allen das minderjährige Kind betreffenden Angelegenheiten, insbesondere der
  Obsorge und der persönlichen Kontakte, ist das Wohl des Kindes (Kindeswohl) als leitender Gesichtspunkt
  zu berücksichtigen und bestmöglich zu gewährleisten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ABGB §179" --gericht Justiz`.
* **OGH RS0130248** (ECLI:AT:OGH0002:2015:RS0130248, ABGB §§ 179, 180), im Wortlaut: „Die beiderseitige
  Obsorge setzt eine Beteiligung beider Eltern an der Betreuung des Kindes voraus. Entscheidend ist
  daher, ob beide Elternteile bereit und in der Lage sind, an der Erfüllung der mit der Obsorge
  verbundenen Aufgaben mitzuwirken.“
* **OGH RS0130247** (ECLI:AT:OGH0002:2015:RS0130247), im Wortlaut: „Nach der neuen Rechtslage ist für die
  Obsorgeregelung ausschließlich das Kindeswohl maßgeblich.“
Beide Rechtssätze betreffen die **gerichtliche Anordnung** der Obsorge und sind hier nur Quelle: Das
Modul rechnet mit dem Wortlaut; ob das Gericht die beiderseitige Obsorge anordnet, ist Wertung
(Kindeswohl, § 138) und daher nicht modelliert.

## Befunde

* **Ehe oder Erklärung (`unverheiratet_nur_mutter`):** Wer bei der Geburt nicht verheiratet ist, hat die
  alleinige Obsorge nur bei der Mutter; beide Eltern haben sie erst durch die Eheschließung
  (§ 177 Abs 1 Satz 2), eine wirksame, nicht widerrufene Erklärung vor dem Standesbeamten
  (Abs 2) oder eine dem Gericht vorgelegte Vereinbarung der Eltern (Abs 3: nach dem Wortlaut „vorlegen“, nicht „genehmigen“; hier als Parameter).
* **Scheidung ändert die Obsorge nicht von selbst (`scheidung_aendert_obsorge_nicht`):** Nach Auflösung der
  Ehe oder der häuslichen Gemeinschaft bleibt die Obsorge beider Eltern aufrecht (§ 179 Abs 1), solange
  sie nicht vor Gericht (oder durch gerichtliche Entscheidung) etwas anderes regeln.
* **Haushalt der Hauptbetreuung (`hauptbetreuung_braucht_gesamte_obsorge`):** Der Elternteil, in dessen
  Haushalt das Kind hauptsächlich betreut wird, muss mit der gesamten Obsorge betraut sein (§ 177 Abs 4).
* **Kontaktrecht mit Grenze (`kontaktrecht_gewalt_untersagt`):** Das Kontaktrecht
  besteht für Kind und jeden Elternteil und wird nur eingeschränkt oder untersagt, wenn das Gericht es
  nötig findet, insbesondere bei Gewalt oder nicht erfüllter Pflicht nach § 159 (Abs 2).

## Nicht modelliert

* Gerichtliche Verfahren (Antragsrecht, vorläufige elterliche Verantwortung nach § 180 im Einzelnen,
  Dauer sechs Monate nur als Konstante), Kindeswohlprüfung (§ 138: zwölf Kriterien), Entziehung der
  Obsorge (§ 181) als Wertung, Pflegeeltern (§§ 184, 185), Namensrecht, Vertretung des Kindes.
* Wer die Obsorge hat, wenn beide Eltern verhindert sind (§ 178 Abs 1; Gericht, § 204 ff): `obsorgeNachVerhinderung true true = none`.
* Der Widerruf der Erklärung vor dem Standesbeamten (§ 177 Abs 2 Satz 4, acht Wochen) ist nur als
  Parameter `erklaerungWirksam` (wirksam und nicht widerrufen) enthalten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Obsorge

/-- Wer mit der Obsorge betraut ist. -/
inductive Obsorge where
  | beide
  | nurMutter
  | nurVater
  deriving DecidableEq, Repr

/-- § 177 Abs 1 bis 3 ABGB: Obsorge nach der Geburt. `verheiratetBeiGeburt`; `heiratetSpaeter`: die
    Eltern heiraten einander nach der Geburt (Abs 1 Satz 2); `erklaerungWirksam`: die Eltern haben vor
    dem Standesbeamten wirksam bestimmt, dass beide betraut sind, und die Erklärung wurde nicht
    widerrufen (Abs 2); `vereinbarungBeide`: dem Gericht ist eine Vereinbarung über die Obsorge beider
    vorgelegt (Abs 3, vereinfacht). -/
def obsorgeNachGeburt (verheiratetBeiGeburt heiratetSpaeter erklaerungWirksam vereinbarungBeide : Bool) :
    Obsorge :=
  if verheiratetBeiGeburt || heiratetSpaeter || erklaerungWirksam || vereinbarungBeide then .beide
  else .nurMutter

/-- Befund: Unverheiratet bei der Geburt, ohne spätere Heirat, ohne Erklärung und Vereinbarung: nur die
    Mutter ist mit der Obsorge betraut. -/
theorem unverheiratet_nur_mutter :
    obsorgeNachGeburt false false false false = .nurMutter := by decide

/-- Beispiele: jede Möglichkeit führt zur Obsorge beider. -/
example :
    obsorgeNachGeburt true false false false = .beide ∧
    obsorgeNachGeburt false true false false = .beide ∧
    obsorgeNachGeburt false false true false = .beide ∧
    obsorgeNachGeburt false false false true = .beide := by
  decide

/-- Gerichtliche oder vor Gericht geschlossene Regelung nach Auflösung (§ 179 Abs 1 Satz 2). -/
inductive Regelung where
  /-- Keine Regelung: es bleibt bei der bisherigen Obsorge. -/
  | keine
  /-- Ein Elternteil ist allein mit der Obsorge betraut (Vereinbarung vor Gericht oder Entscheidung). -/
  | alleinMutter
  | alleinVater
  deriving DecidableEq, Repr

/-- § 179 Abs 1 ABGB: Obsorge nach Auflösung der Ehe oder der häuslichen Gemeinschaft. Ohne Regelung
    bleibt die bisherige (bei beiden: beide). -/
def obsorgeNachAufloesung (bisher : Obsorge) : Regelung → Obsorge
  | .keine => bisher
  | .alleinMutter => .nurMutter
  | .alleinVater => .nurVater

/-- Befund: Haben beide die Obsorge und gibt es keine Vereinbarung oder Entscheidung, ändert weder die
    Scheidung noch die Auflösung der häuslichen Gemeinschaft etwas. -/
theorem scheidung_aendert_obsorge_nicht : obsorgeNachAufloesung .beide .keine = .beide := by decide

/-- § 177 Abs 4 Satz 2 ABGB: Ist die Obsorge geteilt und lebt das Kind hauptsächlich bei einem
    Elternteil, so muss dieser mit der gesamten Obsorge betraut sein. `betrauteGesamteObsorge`: der
    Haupthaushalt-Elternteil hat die gesamte Obsorge. -/
def hauptbetreuungKorrekt (beideBetraut : Bool) (betrauteGesamteObsorge : Bool) : Bool :=
  !beideBetraut || betrauteGesamteObsorge

/-- Befund: Sind beide betraut, ist die Regelung nur dann zulässig, wenn der Elternteil der
    Hauptbetreuung die gesamte Obsorge hat. -/
theorem hauptbetreuung_braucht_gesamte_obsorge (b g : Bool) (h : b = true)
    (hk : hauptbetreuungKorrekt b g = true) : g = true := by
  subst h; simpa [hauptbetreuungKorrekt] using hk

example : hauptbetreuungKorrekt true true = true ∧ hauptbetreuungKorrekt true false = false := by decide

/-- § 178 Abs 1 ABGB: Ist ein Elternteil, der mit dem anderen gemeinsam betraut war, verhindert
    (gestorben, Aufenthalt seit mindestens sechs Monaten unbekannt, nicht erreichbar oder Obsorge
    entzogen), so ist der andere insoweit allein mit der Obsorge betraut. Sind beide verhindert, ist
    kein Elternteil betraut; wer dann die Obsorge hat (Gericht, § 204 ff), sagt das Modell nicht:
    `none`. -/
def obsorgeNachVerhinderung (mutterVerhindert vaterVerhindert : Bool) : Option Obsorge :=
  match mutterVerhindert, vaterVerhindert with
  | true, false => some .nurVater
  | false, true => some .nurMutter
  | false, false => some .beide
  | true, true => none

example :
    obsorgeNachVerhinderung true false = some .nurVater ∧
    obsorgeNachVerhinderung false true = some .nurMutter ∧
    obsorgeNachVerhinderung false false = some .beide ∧
    obsorgeNachVerhinderung true true = none := by
  decide

/-- Befund (§ 178 Abs 1): Sind beide Eltern verhindert, ist im Modell nie ein Elternteil mit der Obsorge
    betraut (kein `some`); sonst ist stets jemand betraut. -/
theorem beide_verhindert_niemand_betraut (m v : Bool) :
    obsorgeNachVerhinderung m v = none ↔ (m = true ∧ v = true) := by
  cases m <;> cases v <;> simp [obsorgeNachVerhinderung]

/-! ## Persönliche Kontakte (§ 187) -/

/-- Ausgang der Regelung der persönlichen Kontakte. -/
inductive Kontakt where
  /-- Die Beteiligten regeln die Kontakte einvernehmlich (Abs 1 Satz 2). -/
  | einvernehmlich
  /-- Das Gericht regelt auf Antrag in einer dem Wohl des Kindes entsprechenden Weise (Abs 1 Satz 3). -/
  | gerichtlicheRegelung
  /-- Das Gericht schränkt ein oder untersagt (Abs 2). -/
  | eingeschraenktOderUntersagt
  deriving DecidableEq, Repr

/-- § 187 ABGB: `einvernehmen`: Kind und Elternteil haben sich geeinigt; `gewaltOderPflichtverletzung`:
    das Gericht sieht nötigenfalls wegen Gewalt gegen das Kind oder eine wichtige Bezugsperson oder wegen
    Verletzung der Pflicht aus § 159 die Einschränkung oder Untersagung als geboten an. -/
def kontakt (einvernehmen gewaltOderPflichtverletzung : Bool) : Kontakt :=
  if gewaltOderPflichtverletzung then .eingeschraenktOderUntersagt
  else if einvernehmen then .einvernehmlich
  else .gerichtlicheRegelung

/-- Befund: Ist die Einschränkung geboten (Gewalt, Pflicht nach § 159 verletzt), geht sie jedem
    Einvernehmen vor; sonst gilt das Recht auf Kontakt. -/
theorem kontaktrecht_gewalt_untersagt (e : Bool) :
    kontakt e true = .eingeschraenktOderUntersagt := by simp [kontakt]

example :
    kontakt true false = .einvernehmlich ∧ kontakt false false = .gerichtlicheRegelung ∧
    kontakt false true = .eingeschraenktOderUntersagt := by
  decide

end AustrianLawLean.ABGB.Obsorge
