import AustrianLawLean.EMRK.Eingriff

/-!
# Grundrechte des Staatsgrundgesetzes (Art 2, 5, 6, 12, 13 StGG)

Fassung: RIS, 4. Dezember 2026 (Umstellung auf Wertungen: 10. Dezember 2026, AP 191, Lauf 1), CC BY 4.0. Staatsgrundgesetz über die allgemeinen Rechte der
Staatsbürger (Gesetzesnummer 10000006): Art 2 `NOR12000059`, Art 5 `NOR12000061`, Art 6
`NOR12000062`, Art 12 `NOR12000052`, Art 13 `NOR12000053`.

* **Art 2 StGG:** „Vor dem Gesetze sind alle Staatsbürger gleich.“
* **Art 5 StGG:** „Das Eigenthum ist unverletzlich. Eine Enteignung gegen den Willen des Eigenthümers
  kann nur in den Fällen und in der Art eintreten, welche das Gesetz bestimmt.“
* **Art 6 StGG Abs 1:** „Jeder Staatsbürger kann an jedem Orte des Staatsgebietes seinen Aufenthalt
  und Wohnsitz nehmen, Liegenschaften jeder Art erwerben und über dieselben frei verfügen, sowie
  unter den gesetzlichen Bedingungen jeden Erwerbszweig ausüben.“
* **Art 12 StGG:** „Die österreichischen Staatsbürger haben das Recht, sich zu versammeln und Vereine
  zu bilden. Die Ausübung dieser Rechte wird durch besondere Gesetze geregelt.“
* **Art 13 StGG:** „Jedermann hat das Recht, durch Wort, Schrift, Druck oder durch bildliche
  Darstellung seine Meinung innerhalb der gesetzlichen Schranken frei zu äußern.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "StGG Art2" --gericht Vfgh` und die Rechtssätze zu Art 5 und 11
aus der Abfrage zu `EMRK Art11`):

* **Gleichheit (Art 2 StGG):** Der VfGH prüft am „Sachlichkeitsgebot“: Eine Regelung ist nicht
  gleichheitswidrig, wenn „keine Bedenken im Hinblick auf das Sachlichkeitsgebot bestehen“ (Rechtssatz
  zu § 10 Z 1a RATG, Abfrage vom 4. 12. 2026). Dass Art 2 StGG und Art 7 B-VG nach Lehre und
  Rechtsprechung dasselbe Sachlichkeitsgebot tragen, ist hier **Lehre**; das Modell verwendet nur die
  Prüffrage „sachlich gerechtfertigt?“ als Wertung (`Wertung.offen`, wenn nicht entschieden).
* **Eigentum (Art 5 StGG):** VfGH G127/2024 ua (ECLI:AT:VFGH:2025:G127.2024) im Leitsatz: „keine
  Verletzung im Recht auf Unverletzlichkeit des Eigentums auf Grund der im öffentlichen Interesse
  liegenden Eigentumsbeschränkung und der Verhältnismäßigkeit des Eingriffs“. Das Erfordernis
  „öffentliches Interesse“ steht nicht im Wortlaut von Art 5 und folgt hier aus dieser Rechtsprechung.
* **Versammlung (Art 12 StGG):** VfGH E3792/2023 (ECLI:AT:VFGH:2024:E3792.2023) nennt Art 12 StGG
  gemeinsam mit Art 11 EMRK unter den geprüften Normen; die Prüfung folgt in der Sache Art 11 EMRK
  (siehe `Faelle/Versammlung.lean`; ob eine Zusammenkunft eine „Versammlung“ ist: `VersG/Begriff.lean`, die
  Meinungsäußerung auf der Straße ohne Versammlung: `StVO/Verkehrsfremd.lean` und Fall 7.13,
  `Faelle/Einzelkundgebung.lean`). **Analogie:** Das Modell wendet auf Art 5, 6, 12 und 13 StGG
  dasselbe Schema wie auf Art 8, 10, 11 EMRK an, mit dem „öffentlichen Interesse“ als einzigem Ziel.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Die Freiheitsrechte (Art 5, 6, 12, 13) verwenden das Schema aus `EMRK/Eingriff.lean` (`Sachverhalt`, `pruefe`): Schutzbereich,
gesetzliche Grundlage, Zielverfolgung (hier das **öffentliche Interesse**) und Verhältnismäßigkeit sind `Wertung` mit der Voreinstellung
`offen`, der Eingriff ist eine Tatsache (`Bool`); das Ergebnis hat den Offen-Ausgang `Ergebnis.offen` mit der Stufe. Der Personenkreis
(Staatsbürger oder Jedermann) steht im Wortlaut fest: Er wird mit dem Schutzbereich nach Kleene verknüpft, ein Nicht-Staatsbürger ist bei
Art 6 und Art 12 daher auch bei offenem Schutzbereich `nichtBetroffen`. Die Gleichheitsprüfung (Art 2) führt die **Ungleichbehandlung**
(Vergleichbarkeit der Sachverhalte) und die **Sachlichkeit** als Wertung, die Staatsbürgerschaft als Tatsache; sie hat den Ausgang `GleichheitsErgebnis.offen`.
Ein feststehendes `nein` schlägt `offen` (keine Ungleichbehandlung: `keineUngleichbehandlung`, auch bei offener Sachlichkeit). Bei entschiedenen
Werten ist das Ergebnis das der früheren Fassung mit `Bool`-Parametern (verglichen mit der Fassung vor der Umstellung).

## Befunde

* **Staatsbürger-Rechte (`staatsbuerger_rechte`, Beispiel `art12_gilt_nur_fuer_staatsbuerger`):**
  Art 12 StGG und Art 6 StGG sprechen von „Staatsbürgern“; für jeden Sachverhalt (auch mit offenem
  Schutzbereich) ist ein Nicht-Staatsbürger bei beiden `nichtBetroffen`, bei Art 5 und Art 13 ändert
  die Staatsbürgerschaft nichts; Art 11 EMRK („Alle Menschen“) und Art 13 StGG („Jedermann“) gelten
  für alle.
  Ein Drittstaatsangehöriger ist bei einer Versammlungsuntersagung vom Schutzbereich des Art 12 StGG
  nicht erfasst (`nichtBetroffen`), wohl aber von Art 11 EMRK (`art12_und_art11_unterschied`).
* **Gesetzesvorbehalt in allen vier Freiheitsrechten (`ohne_gesetz_nie_gerechtfertigt`, `ohne_gesetz_verletzt`):** Art 5
  („welche das Gesetz bestimmt“), Art 6 („gesetzlichen Bedingungen“), Art 12 („durch
  besondere Gesetze geregelt“) und Art 13 („gesetzlichen Schranken“): ohne Gesetz kein
  gerechtfertigter Eingriff, und mit Schutzbereich und Eingriff ist er verletzt, auch wenn das öffentliche Interesse und die Verhältnismäßigkeit offen sind.
* **Gleichheit ist ein anderes Schema (`gleichheit_pruefe`):** Art 2 StGG prüft keine Ziele aus einem
  Katalog, sondern Gleichbehandlung oder sachliche Rechtfertigung der Differenzierung; das Ergebnis
  bleibt an der Wertung `sachlich` hängen, ist sie offen, ist es auch das Ergebnis (`gleichheit_sachlichkeit_offen`); was feststeht,
  steht in `gleichheit_feststehend`, und eine getroffene Entscheidung kippt nicht (`gleichheit_bestimmt_bleibt`).

## Nicht modelliert

* Art 2 StGG und Art 7 B-VG, Art 14 EMRK (Diskriminierungsverbot) und die Reichweite für Fremde
  (Art I Abs 1 BVG gegen rassische Diskriminierung); die Sachlichkeitsprüfung selbst (die Wertung `sachlich` ist eine Eingabe).
* Enteignung und Eigentumsbeschränkung (Art 5): die Unterscheidung und die Entschädigung; Art 1
  1. ZP EMRK (Eigentum): siehe `StGG/Eigentum.lean` (dort auch Art 7 StGG als Wortlaut).
* Art 6: Erwerbsfreiheit gegenüber der Freizügigkeit (Abs 1 enthält beides; siehe `StGG/Erwerbsfreiheit.lean`
  und `StGG/Freizuegigkeit.lean`, dort auch Art 4 StGG und Art 2 und 3 des 4. ZP) und die „todte Hand“
  (Abs 2: Wortlaut in `StGG/Erwerbsfreiheit.lean`, keine Rechtsprechung gelesen); Art 13 Abs 2 und 3 (Zensurverbot, Konzessionssystem); die besonderen Gesetze zu Art 12
  (Versammlungsgesetz, Vereinsgesetz).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Grundrechte

open EMRK.Eingriff Grundlagen.Wertung

/-- Das einzige „Ziel“ der StGG-Grundrechte im Modell: ein öffentliches Interesse (nicht im
    Wortlaut, sondern aus der Rechtsprechung; siehe Dateikopf). Ob der Eingriff im öffentlichen Interesse liegt, ist die Wertung
    `Sachverhalt.zielVerfolgt`; das genannte Ziel selbst ist nur der Anknüpfungspunkt. -/
inductive Interesse where
  | oeffentlich
  deriving DecidableEq, Repr

/-- Schema der StGG-Freiheitsrechte mit Gesetzesvorbehalt. -/
def oeffentlichesInteresse : Schema Interesse := ⟨[.oeffentlich]⟩

/-- Prüfung eines StGG-Grundrechts. `nurStaatsbuerger` sagt, ob das Recht dem Wortlaut nach nur
    Staatsbürgern zusteht; ein Nicht-Staatsbürger ist dann `nichtBetroffen`, auch wenn der Schutzbereich sonst offen wäre (der
    Personenkreis steht im Wortlaut fest). Der Schutzbereich wird dazu mit der Tatsache „Staatsbürger oder Jedermann-Recht“ nach
    Kleene verknüpft (`Wertung.und`). -/
def pruefeStGG (nurStaatsbuerger staatsbuerger : Bool) (s : Sachverhalt Interesse) : Ergebnis :=
  pruefe oeffentlichesInteresse
    { s with schutzbereich := Wertung.und s.schutzbereich (Wertung.ofBool (staatsbuerger || !nurStaatsbuerger)) }

/-- Art 5 StGG (Eigentum): Jedermann-Recht im Modell (der Wortlaut nennt keinen Personenkreis). -/
def art5 (staatsbuerger : Bool) (s : Sachverhalt Interesse) : Ergebnis :=
  pruefeStGG false staatsbuerger s

/-- Art 6 StGG Abs 1 (Aufenthalt, Liegenschaftserwerb, Erwerbsfreiheit): „Jeder Staatsbürger“. -/
def art6 (staatsbuerger : Bool) (s : Sachverhalt Interesse) : Ergebnis :=
  pruefeStGG true staatsbuerger s

/-- Art 12 StGG (Versammlungs- und Vereinsfreiheit): „Die österreichischen Staatsbürger“. -/
def art12 (staatsbuerger : Bool) (s : Sachverhalt Interesse) : Ergebnis :=
  pruefeStGG true staatsbuerger s

/-- Art 13 StGG (Meinungsfreiheit): „Jedermann“. -/
def art13 (staatsbuerger : Bool) (s : Sachverhalt Interesse) : Ergebnis :=
  pruefeStGG false staatsbuerger s

/-- Beispielsachverhalt: alle Stufen bestanden (Schutzbereich, gesetzliche Grundlage, öffentliches Interesse und Verhältnismäßigkeit
    sind hier als `ja` angenommen). -/
def vollstaendig : Sachverhalt Interesse :=
  { schutzbereich := .ja, eingriff := true, gesetzlicheGrundlage := .ja, ziel := some .oeffentlich,
    zielVerfolgt := .ja, verhaeltnismaessig := .ja }

/-- Art 12 StGG gilt nur für Staatsbürger: ein Fremder ist nicht betroffen, ein Staatsbürger
    gerechtfertigt; Art 13 gilt für jedermann. -/
theorem art12_gilt_nur_fuer_staatsbuerger :
    art12 false vollstaendig = .nichtBetroffen ∧ art12 true vollstaendig = .gerechtfertigt ∧
    art13 false vollstaendig = .gerechtfertigt := by
  decide

/-- Allgemein, für jeden Sachverhalt (auch mit offenem Schutzbereich): Art 6 und Art 12 StGG
    („Staatsbürger“) sind für einen Nicht-Staatsbürger `nichtBetroffen`; Art 5 und Art 13 StGG
    („Jedermann“, Eigentum ohne Personenkreis) kommen für ihn zum selben Ergebnis wie für einen
    Staatsbürger, und Art 6 und Art 12 verhalten sich für einen Staatsbürger wie diese. -/
theorem staatsbuerger_rechte (s : Sachverhalt Interesse) :
    art6 false s = .nichtBetroffen ∧ art12 false s = .nichtBetroffen ∧
    art5 false s = art5 true s ∧ art13 false s = art13 true s ∧
    art6 true s = art13 false s ∧ art12 true s = art13 false s := by
  have hu : ∀ w : Wertung, Wertung.und w .ja = w := fun w => by cases w <;> rfl
  have hn : ∀ w : Wertung, Wertung.und w .nein = .nein := fun w => by cases w <;> rfl
  simp [art5, art6, art12, art13, pruefeStGG, pruefe, Wertung.ofBool, hu, hn]

/-- Art 12 StGG ist für den Drittstaatsangehörigen nicht einschlägig, Art 11 EMRK schon:
    derselbe Sachverhalt führt zu zwei Ergebnissen. -/
theorem art12_und_art11_unterschied :
    art12 false vollstaendig = .nichtBetroffen ∧
    pruefe art11 (EMRK.Eingriff.vollstaendig .oeffentlicheSicherheit) = .gerechtfertigt := by
  decide

/-- Gesetzesvorbehalt: in allen vier Freiheitsrechten ist ein Eingriff ohne gesetzliche Grundlage (`nein`) nie
    gerechtfertigt, gleich ob Staatsbürger oder nicht. -/
theorem ohne_gesetz_nie_gerechtfertigt (staatsbuerger : Bool) (s : Sachverhalt Interesse)
    (h : s.gesetzlicheGrundlage = .nein) :
    art5 staatsbuerger s ≠ .gerechtfertigt ∧ art6 staatsbuerger s ≠ .gerechtfertigt ∧
    art12 staatsbuerger s ≠ .gerechtfertigt ∧ art13 staatsbuerger s ≠ .gerechtfertigt := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    exact ohne_grundlage_nie_gerechtfertigt _ _ (by simpa using h)

/-- **Was bei offener Wertung feststeht (Gesetzesvorbehalt):** Für einen Staatsbürger mit eröffnetem Schutzbereich und
    Eingriff ist der Eingriff ohne gesetzliche Grundlage (`nein`) in allen vier Freiheitsrechten verletzt, auch wenn das öffentliche
    Interesse und die Verhältnismäßigkeit offen sind. -/
theorem ohne_gesetz_verletzt (s : Sachverhalt Interesse) (h1 : s.schutzbereich = .ja) (h2 : s.eingriff = true)
    (h3 : s.gesetzlicheGrundlage = .nein) :
    art5 true s = .verletzt .keineGesetzlicheGrundlage ∧ art6 true s = .verletzt .keineGesetzlicheGrundlage ∧
    art12 true s = .verletzt .keineGesetzlicheGrundlage ∧ art13 true s = .verletzt .keineGesetzlicheGrundlage := by
  simp [art5, art6, art12, art13, pruefeStGG, pruefe, mangel?, Wertung.ofBool, Wertung.und, h1, h2, h3]

/-- Eigentum: ohne Verhältnismäßigkeit verletzt, mit ihr gerechtfertigt, offen bleibt offen. -/
example : art5 true vollstaendig = .gerechtfertigt ∧
    art5 true { vollstaendig with verhaeltnismaessig := .nein } = .verletzt .unverhaeltnismaessig ∧
    art5 true { vollstaendig with verhaeltnismaessig := .offen } = .offen .verhaeltnismaessigkeit ∧
    art5 true { vollstaendig with gesetzlicheGrundlage := .nein } = .verletzt .keineGesetzlicheGrundlage := by
  decide

/-- Eigentum: Ist das öffentliche Interesse (`zielVerfolgt`) nicht entschieden, ist das Ergebnis offen, nie gerechtfertigt;
    verneint, ist der Eingriff verletzt. -/
example : art5 true { vollstaendig with zielVerfolgt := .offen } = .offen .ziel ∧
    art5 true { vollstaendig with zielVerfolgt := .nein } = .verletzt .keinLegitimesZiel := by
  decide

/-- Art 6 StGG: Erwerbsfreiheit, nur Staatsbürger. -/
example : art6 true vollstaendig = .gerechtfertigt ∧ art6 false vollstaendig = .nichtBetroffen := by
  decide

/-- Die Verknüpfung des Schutzbereichs mit dem Personenkreis verfeinert sich mit dem Schutzbereich: Wird ein offener
    Schutzbereich entschieden, bleibt ein entschiedenes Ergebnis von `pruefeStGG` bis auf den Grund einer Verletzung gleich
    (`pruefe_bestimmt_bleibt`). -/
theorem pruefeStGG_bestimmt_bleibt (nurStaatsbuerger staatsbuerger : Bool) {s s' : Sachverhalt Interesse}
    (h : s.Verfeinert s') (hb : ∀ st, pruefeStGG nurStaatsbuerger staatsbuerger s ≠ .offen st) :
    (pruefeStGG nurStaatsbuerger staatsbuerger s).GleichBisAufGrund (pruefeStGG nurStaatsbuerger staatsbuerger s') := by
  apply pruefe_bestimmt_bleibt oeffentlichesInteresse _ hb
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
  refine ⟨?_, h2, h3, h4, h5, h6⟩
  exact Wertung.und_mono h1 (Wertung.verfeinert_refl _)

/-- Ergebnis der Gleichheitsprüfung nach Art 2 StGG. -/
inductive GleichheitsErgebnis where
  /-- Kein Staatsbürger: Art 2 StGG spricht von „Staatsbürgern“, die Prüfung ist hier nicht
      eröffnet (das sagt nichts darüber, ob die Ungleichbehandlung sonst zulässig wäre). -/
  | nichtBetroffen
  | keineUngleichbehandlung
  | unsachlich
  | sachlichGerechtfertigt
  /-- Nicht entschieden: Ob ungleich behandelt wird oder ob die Differenzierung sachlich ist, ist offen und kein Ausgang steht
      fest. Weder „sachlich gerechtfertigt“ noch „unsachlich“; nie wie „zulässig“ zu lesen. -/
  | offen
  deriving DecidableEq, Repr

/-- Art 2 StGG: „Vor dem Gesetze sind alle Staatsbürger gleich.“ Prüfung: Staatsbürger (Tatsache)? Wird ungleich behandelt
    (`ungleichbehandelt`: Vergleichbarkeit der Sachverhalte, Wertung)? Ist die Differenzierung sachlich gerechtfertigt (`sachlich`:
    Wertung)? **Reihenfolge:** Kein Staatsbürger: `nichtBetroffen`. Keine Ungleichbehandlung (`nein`): `keineUngleichbehandlung`,
    gleich ob die Sachlichkeit entschieden ist (ein feststehendes `nein` schlägt `offen`). Ungleichbehandlung `ja`: die Sachlichkeit
    entscheidet (`ja`: `sachlichGerechtfertigt`, `nein`: `unsachlich`, `offen`: `offen`). Ist die Ungleichbehandlung offen, ist das
    Ergebnis offen, denn es kann `keineUngleichbehandlung` und `sachlichGerechtfertigt` oder `unsachlich` werden. Bei entschiedenen
    Werten ist das Ergebnis das der früheren `Bool`-Fassung. Beide Wertungen haben keine Voreinstellung; wer sie nicht kennt, gibt
    `Wertung.offen` an. -/
def gleichheit_pruefe (staatsbuerger : Bool) (ungleichbehandelt sachlich : Wertung) : GleichheitsErgebnis :=
  if staatsbuerger = false then .nichtBetroffen
  else match ungleichbehandelt, sachlich with
    | .nein, _ => .keineUngleichbehandlung
    | .ja, .ja => .sachlichGerechtfertigt
    | .ja, .nein => .unsachlich
    | _, _ => .offen

/-- Die Gleichheitsprüfung kennt fünf Ausgänge: vier entschiedene und `offen`; nur die Sachlichkeit entscheidet über Verletzung
    oder Rechtfertigung. -/
theorem gleichheit_pruefe_fuenf_ausgaenge :
    gleichheit_pruefe false .ja .ja = .nichtBetroffen ∧
    gleichheit_pruefe true .nein .ja = .keineUngleichbehandlung ∧
    gleichheit_pruefe true .ja .ja = .sachlichGerechtfertigt ∧
    gleichheit_pruefe true .ja .nein = .unsachlich ∧
    gleichheit_pruefe true .ja .offen = .offen := by
  decide

/-- Für einen Staatsbürger, der ungleich behandelt wird, hängt das Ergebnis genau an `sachlich`. -/
theorem gleichheit_haengt_an_sachlichkeit (sachlich : Wertung) :
    gleichheit_pruefe true .ja sachlich = .sachlichGerechtfertigt ↔ sachlich = .ja := by
  cases sachlich <;> simp [gleichheit_pruefe]

/-- **Was bei offener Wertung feststeht:** Wird nicht ungleich behandelt (`nein`), steht `keineUngleichbehandlung` fest, auch wenn
    die Sachlichkeit offen ist; für einen Nicht-Staatsbürger steht `nichtBetroffen` fest, was auch offen ist. -/
theorem gleichheit_feststehend (sachlich ungleich : Wertung) :
    gleichheit_pruefe true .nein sachlich = .keineUngleichbehandlung ∧
    gleichheit_pruefe false ungleich sachlich = .nichtBetroffen := by
  cases sachlich <;> cases ungleich <;> decide

/-- Eine offene Sachlichkeit ergibt für einen ungleich behandelten Staatsbürger nie „sachlich gerechtfertigt“ oder „unsachlich“. -/
theorem gleichheit_sachlichkeit_offen (ungleich : Wertung) (h : ungleich ≠ .nein) :
    gleichheit_pruefe true ungleich .offen = .offen := by
  cases ungleich <;> simp_all [gleichheit_pruefe]

/-- Sind beide Wertungen entschieden, gibt es nie den Ausgang `offen`. -/
theorem gleichheit_entschieden_nie_offen (staatsbuerger : Bool) (ungleich sachlich : Wertung)
    (h1 : ungleich ≠ .offen) (h2 : sachlich ≠ .offen) : gleichheit_pruefe staatsbuerger ungleich sachlich ≠ .offen := by
  cases staatsbuerger <;> cases ungleich <;> cases sachlich <;> simp_all [gleichheit_pruefe]

/-- **Monotonie (eine getroffene Entscheidung kippt nie):** Ist das Ergebnis bei offenen Wertungen schon entschieden, ergibt jede
    Entscheidung der offenen Wertungen dasselbe Ergebnis. -/
theorem gleichheit_bestimmt_bleibt (staatsbuerger : Bool) {u u' s s' : Wertung}
    (hu : Wertung.Verfeinert u u') (hs : Wertung.Verfeinert s s')
    (hb : gleichheit_pruefe staatsbuerger u s ≠ .offen) :
    gleichheit_pruefe staatsbuerger u' s' = gleichheit_pruefe staatsbuerger u s := by
  unfold Wertung.Verfeinert at hu hs
  cases staatsbuerger <;> cases u <;> cases u' <;> cases s <;> cases s' <;> simp_all [gleichheit_pruefe]

end AustrianLawLean.StGG.Grundrechte
