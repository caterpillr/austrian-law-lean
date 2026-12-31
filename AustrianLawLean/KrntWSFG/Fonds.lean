import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Wildschadensfondsgesetz: Unterstützung aus dem Kärntner Wildschadensfonds

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 20000327, geltende Fassung am 31. Dezember 2026. Die Paragraphen § 1, § 3 und § 4 in
der Fassung seit 18. März 2025 (§ 3: `LKT40020224`) (`LKT40020223` für § 1, `LKT40020225` für § 4; die frühere Fassung von 1. Jänner 2019 bis
17. März 2025 ist nicht gelesen). § 5 (`LKT40012367`), § 8 (`LKT40012370`), § 13 (`LKT40012375`) und § 19 (`LKT40012381`) in der
Fassung seit 1. Jänner 2019.

Zitate (wörtlich, gekürzt):
* **§ 1:** „Ziel dieses Gesetzes ist es, im Land Kärnten zur Abdeckung von Schäden, die durch Bär, Luchs, Wolf, Biber oder
  Fischotter insbesondere in der Landwirtschaft, Forstwirtschaft, Almwirtschaft oder Fischereiwirtschaft verursacht wurden,
  Unterstützungsleistungen zu erbringen.“
* **§ 3:** „Die Aufgabe des Fonds besteht in der Erbringung von Unterstützungsleistungen an natürliche oder juristische Personen
  (im Folgenden „Geschädigte“ genannt), die insbesondere in der Landwirtschaft, Forstwirtschaft, Almwirtschaft oder Fischereiwirtschaft
  unmittelbar Schäden erlitten haben, welche durch Wildarten gemäß § 1 verursacht worden sind.“
* **§ 4 Abs 1:** „Als Schaden, zu dessen Abdeckung eine Unterstützungsleistung nach diesem Gesetz erbracht werden darf, gilt ein durch
  eine Wildart gemäß § 1 an Grund und Boden und dessen noch nicht eingebrachten Erzeugnissen sowie an Haustieren, Nutztieren und
  Fischen verursachter Schaden.“
* **§ 4 Abs 2 Einleitung:** „Unterstützungsleistungen dürfen nur erbracht werden, wenn die in den Richtlinien (§ 5) festgesetzten
  Kriterien erfüllt sind und den nachstehenden Grundsätzen entsprochen wird:“
* **§ 4 Abs 2 Z 1:** „eine Unterstützungsleistung darf nur aufgrund eines schriftlichen, beim Fonds einzubringenden Antrages erbracht werden;“
* **§ 4 Abs 2 Z 2:** „die Antragstellung hat innerhalb eines in den Richtlinien festgelegten Zeitraumes, nachdem der Geschädigte von dem
  Schaden Kenntnis erlangt hat und innerhalb dessen eine taugliche Feststellung gemäß Z 3 möglich ist, zu erfolgen;“
* **§ 4 Abs 2 Z 4:** „die Finanzierung der Unterstützungsleistung muss aus den nach § 12 aufgebrachten Mitteln des Fonds gesichert sein;“
* **§ 4 Abs 2 Z 5:** „eine Unterstützungsleistung ist ausgeschlossen, wenn der Geschädigte den Schaden vorsätzlich oder grob fahrlässig
  herbeigeführt hat;“
* **§ 4 Abs 2 Z 6:** „jede Geld- oder Sachentschädigung, die bereits von dritter Seite geleistet wurde, ist vom ermittelten
  Schadensbetrag abzuziehen.“
* **§ 4 Abs 3:** „Abweichend von Abs. 1 und 2 dürfen die Richtlinien vorsehen, dass in besonders berücksichtigungswürdigen Fällen nach
  Maßgabe verfügbarer Mittel Unterstützungsleistungen auch für Wildschäden, die durch andere ganzjährig geschonte Wildarten als jene
  gemäß § 1 verursacht worden sind, erbracht werden.“
* **§ 4 Abs 4:** „Auf die Erbringung einer Unterstützungsleistung aus Fondsmitteln aufgrund dieses Gesetzes besteht kein Rechtsanspruch.“
* **§ 8 Abs 1 (Auszug):** „[…] hat der Vorsitzende das Kuratorium so rechtzeitig zu einer Sitzung einzuberufen, dass diese längstens
  binnen drei Wochen nach dem Einlangen des gestellten Verlangens beim Vorsitzenden stattfinden kann.“
* **§ 8 Abs 5:** „Das Kuratorium ist beschlussfähig, wenn der Vorsitzende oder sein Stellvertreter sowie mindestens zwei weitere
  stimmberechtigte Mitglieder anwesend sind. […] Stimmenthaltung gilt als Ablehnung. […] Bei Stimmengleichheit gibt die Stimme des
  Vorsitzenden den Ausschlag.“

Annahmen (Lesarten, im Modell ausdrücklich):
* **Fassungsstichtag (`fassungStichtag`):** Für einen Schaden vor dem 18. März 2025 ist das Ergebnis `offen`, weil § 1 und § 4
  in der früheren Fassung nicht gelesen sind.
* **Tag des Schadens (`schadensTag`):** Lesart: der Tag, an dem der Schaden eingetreten ist. Der Text sagt nicht ausdrücklich, welcher
  Tag die Fassung bestimmt.
* **Schadensobjekt (`objekt`):** Der Wortlaut von § 4 Abs 1 erfasst Grund und Boden samt noch nicht eingebrachten Erzeugnissen,
  Haustiere, Nutztiere und Fische. Eingebrachte Erzeugnisse, Gebäude, Zäune und sonstiges Vermögen fallen nicht darunter.
* **Antragsfrist (§ 4 Abs 2 Z 2):** Die Frist steht in den Richtlinien, nicht im Gesetz. Ohne Richtlinien-Frist (`none`) ist die
  Antragstellung `offen`. Lesart: der Tag der Kenntnis zählt nicht mit; die Frist endet am Tag `n` nach der Kenntnis
  (`Datum.plusTage`). Ob ein Fristende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, sagt das Gesetz nicht.
  Deshalb ist nur ein Eingang zwischen dem rechnerischen und dem verschobenen Ende `offen`; danach ist er verspätet.
* **Feststellung (§ 4 Abs 2 Z 2, zweiter Teil):** Die Frage, ob eine taugliche Feststellung innerhalb der Frist möglich war, ist eine
  Eingabe (`feststellbar`); `nein` schließt aus.
* **Abs 3 weicht von Abs 1 und 2 ab:** Für andere ganzjährig geschonte Arten ist das Ergebnis `offen`, weil die Richtlinien allein
  über die Ausnahmen entscheiden und deren Inhalt nicht im Gesetz steht.
* **Schadensberechnung:** Der Schadensbetrag in Cent ist eine Eingabe. § 4 Abs 1 verweist auf die Grundsätze des § 75 Abs 1 bis 4
  des Kärntner Jagdgesetzes 2000 („sinngemäß anzuwenden“); diese Grundsätze sind hier nicht modelliert.
* **Überschuss der Drittleistungen:** Übersteigt die Drittleistung den Schaden, sagt das Gesetz nicht, ob der Überschuss
  auszugleichen ist. Die Höchstgrenze ist dann wie bei gleicher Höhe `hoechstens 0`; eine Rückforderung ist nicht modelliert.
* **Richtlinien-Ausmaß (§ 5 Abs 2 Z 5):** Die Obergrenze der Richtlinien ist nicht modelliert; `hoechstens` ist deshalb eine
  Höchstgrenze vor dem Richtlinien-Ausmaß.

## Geltungsbeginn

Das Gesetz gilt nach § 18 seit 1. Jänner 2019. Die Übergangsbestimmungen des § 19 (Bestellung des Kuratoriums, Richtlinien innerhalb
von drei Monaten, erster Voranschlag) sind erledigt und ohne Wirkung auf heutige Schäden. Die Fassung von § 1 und § 4 seit 18. März 2025
gilt für Schäden ab diesem Tag (`fassungStichtag`). Für einen früheren Schaden ist das Ergebnis `offen`; die frühere Fassung ist nicht gelesen.

Frühjahr 2020: Die Antragsfrist (§ 4 Abs 2 Z 2) ist eine Eingabe nach den Richtlinien, keine gesetzliche Frist. Die Hemmung nach dem
COVID-19-Gesetz für Fristen vor Behörden (2020-03-22 bis 2020-04-30) ist nicht eingebaut; für Schäden aus dieser Zeit liefert `unterstuetzung`
ohnehin `offen` (vor dem Stichtag 2025).

## Richtlinien des Fonds (5. Änderung, genehmigt am 1. März 2026)

Gelesen am 31. Dezember 2026 auf der Seite des Landes Kärnten (Abteilung 10, ‚Fonds‘); nicht im RIS. Auszüge aus Punkt III:

* **4.1 (4):** ‚Der Geschädigte hat einen durch Bär, Wolf und Luchs verursachten Schadensfall unverzüglich, nach Kenntnis des
  Schadensfalles, den Rissbegutachtern zu melden.‘ Fischotter an Teichen und Biber: ‚unverzüglich […], längstens jedoch binnen 14
  Tagen‘ an die Geschäftsstelle. Biber im Wald: ‚innerhalb einer Frist von 6 Monaten nach Kenntnis des Schadens‘. Fischotter an
  Fließgewässern: ‚einmal jährlich‘.
* **4.2.1 b:** Der Online-Antrag ist bei Bär, Wolf und Luchs ohne Verzug nach der Rissbegutachtung einzubringen.
* **4.2.2 b** (steht unter Fischotter und Biber): Bei verschuldet verspäteter Meldung oder fehlender Mitwirkung keine Leistung;
  in Härtefällen kann der Fonds sie trotzdem gewähren.
* **6 (1):** höchstens 7.500 Euro je Antragsteller und Schadensfall sowie je Jahr.

Modelliert ist davon nur die Meldefrist (`meldungRechtzeitig`); Härtefälle, Antragstellung nach der Begutachtung, Höchstbetrag,
Anteilskürzung und Schadensminderungspflichten sind nicht gerechnet.

## Rechtsprechung

Keine Entscheidung zu diesem Gesetz im Rechtsinformationssystem gefunden (Suche nach dem Titel in Vwgh, Lvwg, Vfgh und Justiz; ohne Treffer).

## Spannungen

Punkt III.11 der Richtlinien erlaubt in besonders berücksichtigungswürdigen Fällen Leistungen auch für sonstige Wildschäden.
§ 4 Abs 3 des Gesetzes erlaubt das nur für „andere ganzjährig geschonte Wildarten“. Das Modell folgt dem Gesetz.

## Befunde

* Die Richtlinien (§ 5) binden den Fonds und haben nach § 5 Abs 1 „keine Außenwirkung“. Die Richtlinien-Frist ist deshalb eine Eingabe
  (`fristgerecht`), die der Geschädigte nicht allein aus dem Gesetz herleitet. Das Gesetz nennt die rechtzeitige Antragstellung selbst
  als Voraussetzung (§ 4 Abs 2 Z 2).
* Die Unterstützung ist kein Anspruch (§ 4 Abs 4). Das Modell kennt deshalb kein Ergebnis ‚Anspruch‘, nur `hoechstens` als
  Höchstgrenze einer Leistung, die der Fonds erbringen darf.
* Bei Ursachen nach § 1 geht ein Ausschluss, der aus den Tatsachen feststeht (Schadensobjekt außerhalb von § 4 Abs 1, nicht
  unmittelbar erlittener Schaden, Vorsatz oder grobe Fahrlässigkeit, nicht gestellter Antrag), einer offenen Wertung vor
  (`unterstuetzung`, Reihenfolge). Für andere ganzjährig geschonte Arten (§ 4 Abs 3) ist das Ergebnis immer `offen`.

## Nicht modelliert

* § 1 und § 4 Abs 1: Die Schadensberechnung nach § 75 Abs 1 bis 4 K-JG (Verweis, nicht gelesen).
* § 4 Abs 2 Z 3: Die Feststellung von Ursache, Art und Ausmaß unter Mitwirkung des Geschädigten durch den Fonds.
* § 4 Abs 3: Unterstützung für andere geschonte Wildarten nur bei Richtlinien; das Modell gibt dafür `offen`.
* § 4 Abs 5 (Rückerstattung bei unvollständigen Angaben) und § 5 Abs 2 Z 6 (Zustimmung zu Maßnahmen): nicht als Rechenregel.
* § 5 (Richtlinien), § 7 (Zusammensetzung des Kuratoriums, Ersatzmitglieder, Funktionsperiode, Abs 3), § 8 Abs 1 Satz 1, § 9, § 10, § 11, § 12 (Mittel),
  § 13 Abs 1 bis 3, 5 und 6 (Gebarung und Berichte), § 14, § 15 (Aufsicht) und § 16 (Mitteilungspflichten): Organisation ohne eigene
  Rechtsfolge für den Geschädigten.
* § 13 Abs 4 (Voranschlag bis 30. Juni, Rechnungsabschluss bis 15. März): Fristen des Fonds gegenüber dem Land. Das Gesetz sagt nicht,
  ob sie an einem Samstag, Sonntag oder Feiertag enden.
* § 17 (entfallen), § 18 und § 19 (Übergangsbestimmungen 2019): erledigt, ohne Wirkung auf heutige Schäden.
-/

-- Modultabelle: §§ 1, 3, 4, 8 Kärntner Wildschadensfondsgesetz (Unterstützung, Beschluss) | `wsfg_vorsatz_schliesst_aus`, `wsfg_beschluss_ohne_vorsitz`

namespace AustrianLawLean.KrntWSFG

open AustrianLawLean.Grundlagen

/-- Ursache des Schadens. `wildartNachParagraf1`: Bär, Luchs, Wolf, Biber oder Fischotter (§ 1). `andereGeschonteArt`: eine
    andere ganzjährig geschonte Art, nur wenn die Richtlinien es vorsehen (§ 4 Abs 3). `sonstige`: alle übrigen Ursachen. -/
inductive Ursache where
  | wildartNachParagraf1
  | andereGeschonteArt
  | sonstige
  deriving DecidableEq, Repr

/-- Geschädigtes Objekt (§ 4 Abs 1). `bodenTierFisch`: Grund und Boden samt noch nicht eingebrachten Erzeugnissen, Haustiere,
    Nutztiere und Fische. `anderesVermoegen`: eingebrachte Erzeugnisse, Gebäude, Zäune und sonstiges Vermögen. -/
inductive Objekt where
  | bodenTierFisch
  | anderesVermoegen
  deriving DecidableEq, Repr

/-- Ergebnis der Unterstützung nach diesem Gesetz. -/
inductive Ergebnis where
  /-- Ein Ausschlussgrund steht fest: keine Ursache nach § 1, ein Objekt außerhalb von § 4 Abs 1, kein unmittelbarer Schaden, Antrag nicht schriftlich, keine
      taugliche Feststellung, Vorsatz oder grobe Fahrlässigkeit, Kriterien der Richtlinien nicht erfüllt oder Finanzierung nicht gesichert. -/
  | keineUnterstuetzung
  /-- Nicht entschieden: eine Wertung ist offen, die Richtlinien fehlen, die Fassung ist nicht geprüft oder das Fristende
      fällt auf einen Tag, dessen Verschiebung das Gesetz nicht regelt. -/
  | offen
  /-- Höchstens dieser Betrag in Cent: Schaden minus Drittleistungen. Das Richtlinien-Ausmaß ist nicht berücksichtigt. -/
  | hoechstens (cent : Nat)
  deriving DecidableEq, Repr

/-- Eingaben eines Schadensfalles. Tatsachen sind Pflichtfelder; Wertungen haben keine Voreinstellung. -/
structure Fall where
  /-- Ursache des Schadens (Tatsache). -/
  ursache : Ursache
  /-- Geschädigtes Objekt (Tatsache, § 4 Abs 1). -/
  objekt : Objekt
  /-- Tag des Schadens (Tatsache; Lesart, siehe Dateikopf). Maßgeblich für die Fassung seit 18. März 2025. -/
  schadensTag : Datum
  /-- Der Antrag ist schriftlich eingebracht (§ 4 Abs 2 Z 1). -/
  schriftlich : Wertung.Wertung
  /-- Der Antrag ist innerhalb der Frist der Richtlinien gestellt (§ 4 Abs 2 Z 2, siehe `fristgerecht`). -/
  fristgerecht : Wertung.Wertung
  /-- `ja`: eine taugliche Feststellung war innerhalb der Frist möglich (§ 4 Abs 2 Z 2, zweiter Teil). -/
  feststellbar : Wertung.Wertung
  /-- `ja`: der Geschädigte hat den Schaden vorsätzlich oder grob fahrlässig herbeigeführt (§ 4 Abs 2 Z 5, schließt aus). -/
  vorsatzOderGrobFahrlaessig : Wertung.Wertung
  /-- Die Kriterien der Richtlinien sind erfüllt (§ 4 Abs 2 Einleitung, § 5). -/
  richtlinienKriterien : Wertung.Wertung
  /-- Die Finanzierung ist aus den Fondsmitteln gesichert (§ 4 Abs 2 Z 4). -/
  finanzierungGesichert : Wertung.Wertung
  /-- Ermittelter Schadensbetrag in Cent (Eingabe; die Berechnung nach K-JG § 75 ist nicht modelliert). -/
  schadenCent : Nat
  /-- Drittleistungen in Cent, die vom Schaden abzuziehen sind (§ 4 Abs 2 Z 6). -/
  drittleistungCent : Nat
  /-- `ja`: der Geschädigte hat den Schaden unmittelbar erlitten (§ 3). -/
  unmittelbar : Wertung.Wertung

/-- Tag, ab dem die Fassung von § 1 und § 4 gilt, die hier gelesen ist (`LKT40020223`, `LKT40020225`). -/
def fassungStichtag : Datum := ⟨2025, 3, 18⟩

/-- Antragsfrist nach § 4 Abs 2 Z 2. Die Frist steht in den Richtlinien; `none`: nicht bekannt, also `offen`.
    Lesart: der Tag der Kenntnis zählt nicht mit, das Fristende ist der Tag `n` nach der Kenntnis. Bis zum Fristende `ja`; zwischen ihm
    und dem nächsten Werktag `offen` (die Verschiebung regelt das Gesetz nicht); danach `nein`. -/
def fristgerecht (kenntnis eingang : Datum) (richtlinienTage : Option Nat) : Wertung.Wertung :=
  match richtlinienTage with
  | none => .offen
  | some n =>
    if Datum.lt eingang kenntnis then .offen
    else Fristende.rechtzeitigMitOderOhneVerschiebung (kenntnis.plusTage n) eingang

/-- Die Gruppen der Meldefrist nach Punkt III.4.1 (4) der Richtlinien. -/
inductive Meldeart where
  | baerWolfLuchs
  | fischotterTeichOderBiber
  | biberImWald
  | fischotterFliessgewaesser
  deriving DecidableEq, Repr

/-- Meldefrist der Richtlinien (Punkt III.4.1 (4)). `unverzueglich`: ohne unnötigen Aufschub gemeldet (Wertung). Ein Eingang vor
    der Kenntnis und die jährliche Meldung bei Fließgewässern (kein Stichtag genannt) sind `offen`. Fristende wie bei
    `fristgerecht`. Härtefälle (Punkt III.4.2.2 b) sind nicht berücksichtigt. -/
def meldungRechtzeitig (art : Meldeart) (kenntnis eingang : Datum) (unverzueglich : Wertung.Wertung) : Wertung.Wertung :=
  if Datum.lt eingang kenntnis then .offen
  else match art with
    | .baerWolfLuchs => unverzueglich
    | .fischotterTeichOderBiber => Wertung.Wertung.und unverzueglich (fristgerecht kenntnis eingang (some 14))
    | .biberImWald => Fristende.rechtzeitigMitOderOhneVerschiebung (kenntnis.plusMonate 6) eingang
    | .fischotterFliessgewaesser => .offen

/-- Teiche und Biber: mehr als 14 Tage sind auch bei sonst unverzüglichem Handeln zu spät; im Wald gelten sechs Monate. -/
theorem wsfg_meldefristen :
    meldungRechtzeitig .fischotterTeichOderBiber ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ .ja = .ja ∧
    meldungRechtzeitig .fischotterTeichOderBiber ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ .ja = .nein ∧
    meldungRechtzeitig .fischotterTeichOderBiber ⟨2026, 6, 1⟩ ⟨2026, 6, 10⟩ .nein = .nein ∧
    meldungRechtzeitig .biberImWald ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ .nein = .ja ∧
    meldungRechtzeitig .biberImWald ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ .ja = .nein ∧
    meldungRechtzeitig .baerWolfLuchs ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ .offen = .offen ∧
    meldungRechtzeitig .baerWolfLuchs ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ .ja = .offen ∧
    meldungRechtzeitig .baerWolfLuchs ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ .ja = .ja ∧
    meldungRechtzeitig .fischotterFliessgewaesser ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ .ja = .offen := by
  decide +kernel

/-- Unterstützung nach § 1, § 3, § 4 Abs 1 bis 4. Reihenfolge: zuerst der Stichtag der Fassung, dann die Ursache (§ 4 Abs 3 weicht
    von Abs 1 und 2 ab: andere geschonte Arten `offen`), dann die Ausschlüsse, die aus den Tatsachen feststehen, dann die offenen
    Wertungen, zuletzt der Betrag (nie unter null). -/
def unterstuetzung (f : Fall) : Ergebnis :=
  if Datum.lt f.schadensTag fassungStichtag then .offen
  else if f.ursache = .sonstige then .keineUnterstuetzung
  else if f.ursache = .andereGeschonteArt then .offen
  else if f.objekt = .anderesVermoegen ∨ f.unmittelbar = .nein then .keineUnterstuetzung
  else if f.schriftlich = .nein ∨ f.fristgerecht = .nein ∨ f.feststellbar = .nein
      ∨ f.vorsatzOderGrobFahrlaessig = .ja
      ∨ f.richtlinienKriterien = .nein ∨ f.finanzierungGesichert = .nein then .keineUnterstuetzung
  else if f.schriftlich = .offen ∨ f.fristgerecht = .offen ∨ f.feststellbar = .offen
      ∨ f.vorsatzOderGrobFahrlaessig = .offen ∨ f.richtlinienKriterien = .offen
      ∨ f.finanzierungGesichert = .offen ∨ f.unmittelbar = .offen then .offen
  else .hoechstens (f.schadenCent - f.drittleistungCent)

/-- Ausgewiesen: Eine Ursache `sonstige` führt in der Fassung seit 2025 nie zu einer Leistung. -/
theorem wsfg_sonstige_keine (f : Fall) (h : Datum.lt f.schadensTag fassungStichtag = false) (hu : f.ursache = .sonstige) :
    unterstuetzung f = .keineUnterstuetzung := by
  simp [unterstuetzung, h, hu]

/-- Für Boden, Tier und Fisch (§ 4 Abs 1) schließt Vorsatz oder grobe Fahrlässigkeit des Geschädigten die Unterstützung aus, wenn die
    Ursache in § 1 liegt und die Fassung gilt, auch dann, wenn alle anderen Wertungen offen sind. -/
theorem wsfg_vorsatz_schliesst_aus (f : Fall) (h : Datum.lt f.schadensTag fassungStichtag = false)
    (hs : f.ursache ≠ .sonstige) (hu : f.ursache ≠ .andereGeschonteArt) (ho : f.objekt = .bodenTierFisch)
    (hv : f.vorsatzOderGrobFahrlaessig = .ja) : unterstuetzung f = .keineUnterstuetzung := by
  unfold unterstuetzung
  simp [h, hs, hu, ho, hv]

/-- Für Boden, Tier und Fisch: ein Antrag, der nicht schriftlich gestellt ist, führt zu keiner Leistung (feststehend schlägt offen). -/
theorem wsfg_nicht_schriftlich_keine (f : Fall) (h : Datum.lt f.schadensTag fassungStichtag = false)
    (hs : f.ursache ≠ .sonstige) (hu : f.ursache ≠ .andereGeschonteArt) (ho : f.objekt = .bodenTierFisch)
    (hn : f.schriftlich = .nein) : unterstuetzung f = .keineUnterstuetzung := by
  unfold unterstuetzung
  simp [h, hs, hu, ho, hn]

/-- Beispielfall: ein Wolf hat Schafe gerissen (Schaden 1 000 Euro, Drittleistung 200 Euro), alle Wertungen sind erfüllt. -/
def beispielFall : Fall :=
  ⟨.wildartNachParagraf1, .bodenTierFisch, ⟨2026, 6, 1⟩, .ja, .ja, .ja, .nein, .ja, .ja, 100000, 20000, .ja⟩

example : unterstuetzung beispielFall = .hoechstens 80000 := by decide +kernel
example : unterstuetzung { beispielFall with richtlinienKriterien := .offen } = .offen := by decide +kernel
example : unterstuetzung { beispielFall with ursache := .sonstige } = .keineUnterstuetzung := by decide +kernel
example : unterstuetzung { beispielFall with objekt := .anderesVermoegen } = .keineUnterstuetzung := by decide +kernel
example : unterstuetzung { beispielFall with ursache := .andereGeschonteArt } = .offen := by decide +kernel
example : unterstuetzung { beispielFall with vorsatzOderGrobFahrlaessig := .ja } = .keineUnterstuetzung := by decide +kernel
example : unterstuetzung { beispielFall with feststellbar := .nein } = .keineUnterstuetzung := by decide +kernel
example : unterstuetzung { beispielFall with schadensTag := ⟨2025, 3, 17⟩ } = .offen := by decide +kernel
example : unterstuetzung { beispielFall with schadensTag := ⟨2025, 3, 18⟩ } = .hoechstens 80000 := by decide +kernel
example : unterstuetzung { beispielFall with drittleistungCent := 200000 } = .hoechstens 0 := by decide +kernel
example : unterstuetzung { beispielFall with unmittelbar := .nein } = .keineUnterstuetzung := by decide +kernel
example : unterstuetzung { beispielFall with unmittelbar := .offen } = .offen := by decide +kernel
example : unterstuetzung { beispielFall with ursache := .andereGeschonteArt, objekt := .anderesVermoegen } = .offen := by decide +kernel
example : unterstuetzung { beispielFall with drittleistungCent := 100000 } = .hoechstens 0 := by decide +kernel

example : fristgerecht ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ (some 7) = .ja := by decide +kernel
example : fristgerecht ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ (some 7) = .nein := by decide +kernel
example : fristgerecht ⟨2026, 5, 30⟩ ⟨2026, 6, 8⟩ (some 7) = .offen := by decide +kernel
example : fristgerecht ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ none = .offen := by decide +kernel
example : fristgerecht ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ (some 7) = .offen ∧ fristgerecht ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ (some 7) = .ja := by
  decide +kernel

/-- Sitzung des Kuratoriums auf Verlangen: längstens drei Wochen (21 Tage) nach dem Einlangen des Verlangens (§ 8 Abs 1). -/
def sitzungSpaetestens (einlangen : Datum) : Datum := einlangen.plusTage 21

example : sitzungSpaetestens ⟨2026, 2, 10⟩ = ⟨2026, 3, 3⟩ := by decide +kernel

/-- Ergebnis eines Beschlusses des Kuratoriums (§ 8 Abs 5). -/
inductive Beschluss where
  | nichtBeschlussfaehig
  | ja
  | nein
  /-- Mehr Stimmen als anwesende Stimmberechtigte: unmögliche Eingabe. -/
  | eingabeWiderspruechlich
  deriving DecidableEq, Repr

/-- § 8 Abs 5: beschlussfähig, wenn der Vorsitz oder sein Stellvertreter und mindestens zwei weitere stimmberechtigte Mitglieder
    anwesend sind. Mehrheit der abgegebenen Stimmen; die Enthaltung ist in `nein` enthalten (als Ablehnung). Bei Gleichheit
    entscheidet die Stimme des Vorsitzenden (`vorsitzJa`). Der Umlaufbeschluss nach § 8 Abs 6 ist nicht modelliert. -/
def beschluss (vorsitzAnwesend : Bool) (weitereAnwesend : Nat) (ja nein : Nat) (vorsitzJa : Bool) : Beschluss :=
  if vorsitzAnwesend && 2 ≤ weitereAnwesend then
    if weitereAnwesend + 1 < ja + nein then .eingabeWiderspruechlich
    else if nein < ja then .ja
    else if ja < nein then .nein
    else if vorsitzJa then .ja else .nein
  else .nichtBeschlussfaehig

/-- Ohne den Vorsitz oder seinen Stellvertreter gibt es keinen Beschluss, wie viele Mitglieder auch stimmen. -/
theorem wsfg_beschluss_ohne_vorsitz (w j n : Nat) (v : Bool) : beschluss false w j n v = .nichtBeschlussfaehig := by
  simp [beschluss]

example : beschluss true 4 3 2 true = .ja := by decide +kernel
example : beschluss true 3 2 2 true = .ja := by decide +kernel
example : beschluss true 3 2 2 false = .nein := by decide +kernel
example : beschluss true 2 10 0 false = .eingabeWiderspruechlich := by decide +kernel
example : beschluss true 1 5 0 true = .nichtBeschlussfaehig := by decide +kernel

end AustrianLawLean.KrntWSFG
