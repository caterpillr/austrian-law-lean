/-!
# Pauschalreise und verbundene Reiseleistungen (§ 2 PRG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Pauschalreisegesetz (PRG, BGBl. I Nr. 50/2017),
Gesetzesnummer 20009859, § 2 (`NOR40192807`).

Zitate:
* **§ 2 Abs 1 PRG:** „Reiseleistungen sind 1. die Beförderung einer Person, 2. die Unterbringung einer
  Person, sofern sie nicht wesensmäßig Bestandteil der Beförderung der Person ist und nicht zu
  Wohnzwecken geschieht, 3. die Autovermietung oder die Vermietung anderer Kraftfahrzeuge […] und 4. jede
  andere touristische Leistung, die nicht wesensmäßig Bestandteil einer Reiseleistung nach Z 1, 2 oder 3
  ist.“
* **§ 2 Abs 2 Z 1 PRG:** „Pauschalreise ist eine Kombination aus mindestens zwei verschiedenen Arten von
  Reiseleistungen für den Zweck derselben Reise, wenn a) diese Leistungen von einem Unternehmer auf
  Wunsch oder entsprechend einer Auswahl des Reisenden vor Abschluss eines einzigen Vertrags über
  sämtliche Leistungen zusammengestellt werden oder b) diese Leistungen unabhängig davon, ob separate
  Verträge mit den jeweiligen Erbringern der Reiseleistungen geschlossen werden, aa) in einer einzigen
  Vertriebsstelle erworben werden und vor der Zustimmung des Reisenden zur Zahlung ausgewählt wurden, bb)
  zu einem Pauschal- oder Gesamtpreis angeboten, vertraglich zugesagt oder in Rechnung gestellt werden,
  cc) unter der Bezeichnung „Pauschalreise“ oder einer ähnlichen Bezeichnung beworben oder vertraglich
  zugesagt werden, dd) nach Abschluss eines Vertrags, in dem der Unternehmer dem Reisenden das Recht
  einräumt, eine Auswahl unter verschiedenen Arten von Reiseleistungen zu treffen, zusammengestellt
  werden oder ee) dem Reisenden von einzelnen Unternehmern über verbundene Online-Buchungsverfahren
  vertraglich zugesagt werden, […]“
* **§ 2 Abs 2 Z 2 PRG:** „Eine Kombination von Reiseleistungen, bei denen ausschließlich eine
  Reiseleistungsart nach Abs. 1 Z 1, 2 oder 3 mit einer oder mehreren touristischen Leistungen nach Abs. 1
  Z 4 kombiniert wird, ist keine Pauschalreise, wenn die letztgenannten Leistungen a) keinen erheblichen
  Anteil am Gesamtwert der Kombination ausmachen (Z 3), nicht als wesentliches Merkmal der Kombination
  beworben werden und auch sonst kein wesentliches Merkmal der Kombination sind oder b) erst nach Beginn
  der Erbringung der Reiseleistung nach Abs. 1 Z 1, 2 oder 3 ausgewählt und erworben werden.“
* **§ 2 Abs 2 Z 3 PRG:** „Machen touristische Leistungen 25 vH oder mehr des Gesamtwerts der Kombination
  aus, so ist in der Regel anzunehmen, dass sie einen erheblichen Anteil im Sinn der Z 2 lit. a
  darstellen.“
* **§ 2 Abs 5 Z 1 PRG:** „Verbundene Reiseleistungen sind mindestens zwei verschiedene Arten von
  Reiseleistungen, die einem Reisenden in separaten Verträgen mit den jeweiligen Erbringern der
  Reiseleistungen für den Zweck derselben Reise, die keine Pauschalreise ist, vertraglich zugesagt
  werden, wenn ein Unternehmer dafür Folgendes vermittelt: a) anlässlich eines einzigen Besuchs in seiner
  Vertriebsstelle oder eines einzigen Kontakts mit seiner Vertriebsstelle die getrennte Auswahl und die
  getrennte Zahlung jeder Reiseleistung durch die Reisenden oder b) in gezielter Weise den Erwerb
  mindestens einer weiteren Reiseleistung eines anderen Unternehmers, sofern der weitere Vertrag mit dem
  anderen Unternehmer spätestens 24 Stunden nach Bestätigung der Buchung der ersten Reiseleistung
  geschlossen wird.“
* **§ 2 Abs 5 Z 2 und 3 PRG:** (wie Abs 2 Z 2 und 3, für verbundene Reiseleistungen: eine Reiseleistungsart
  mit touristischen Leistungen ohne erheblichen Anteil, ohne Bewerbung und ohne wesentliches Merkmal sind
  keine verbundenen Reiseleistungen; 25 vH oder mehr gelten in der Regel als erheblich).
* **§ 2 Abs 12 PRG:** „Unvermeidbare und außergewöhnliche Umstände sind Gegebenheiten außerhalb der
  Kontrolle desjenigen, der sich auf sie beruft, sofern sich die Folgen dieser Gegebenheiten auch dann
  nicht hätten vermeiden lassen, wenn alle zumutbaren Vorkehrungen getroffen worden wären.“ (Begriff für
  `Ruecktritt` und `Gewaehrleistung`.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "PRG §2" --gericht Justiz`: keine Treffer.

## Befunde

* **Zwei Arten genügen nicht allein, aber eine ist zu wenig** (`pauschalreise_braucht_zwei_arten`).
* **25-vH-Vermutung** (`vermutung_erheblich_ab_25`): Ab 25 vH touristischem Anteil wird ein erheblicher
  Anteil „in der Regel“ angenommen; das Modell bildet das als Vermutung ab (`vermutungErheblich`), die
  Beurteilung selbst bleibt Parameter (`erheblicherAnteil`).
* **Pauschalreise und verbundene Reiseleistungen schließen einander aus** (`einordnung` liefert genau
  eines; `pauschalreise_nicht_verbunden`).
* Flug und Hotel zu einem Gesamtpreis sind eine Pauschalreise; getrennt gebucht, aber bei einem Besuch
  ausgewählt und gezahlt, nur verbundene Reiseleistungen; Hotel mit Skipass ohne Bedeutung: keines von
  beiden (Beispiele bei `einordnung`).

**Annahmen:** (1) Die Arten der Reiseleistungen entscheidet der Aufrufer (Liste). (2) Der Unternehmer
(§ 2 Abs 9) steht außer Frage; die Zusammenstellungsmerkmale (lit a, lit b aa bis ee) und die
Merkmale für verbundene Reiseleistungen sind Bool-Parameter. (3) Ob ein touristischer Anteil
„erheblich“ ist und ob er „wesentliches Merkmal“ ist, ist Parameter (Wertung).

## Nicht modelliert

* Die Verweise auf die Richtlinien in Abs 1 Z 3, die Begriffe in Abs 3, 4, 6 bis 11, 13 bis 15 außer als
  Parameter, Pflichten bei verbundenen Reiseleistungen (§ 15 PRG: Informationspflichten) und die Insolvenzabsicherung, der
  Anwendungsbereich (§ 1 PRG: Geschäftsreisen, Reisen unter 24 Stunden ohne Übernachtung).
* Die Frage, wer Reiseveranstalter oder Reisevermittler ist (Abs 7 und 8).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PRG.Begriff

/-- Art der Reiseleistung (§ 2 Abs 1 Z 1 bis 4 PRG). -/
inductive Art where
  /-- Z 1: Beförderung einer Person. -/
  | befoerderung
  /-- Z 2: Unterbringung (nicht Wohnzwecke, nicht wesensmäßig Teil der Beförderung). -/
  | unterbringung
  /-- Z 3: Autovermietung oder Vermietung anderer Kraftfahrzeuge. -/
  | kfzVermietung
  /-- Z 4: andere touristische Leistung. -/
  | touristisch
  deriving DecidableEq, Repr

/-- Eine Kombination von Reiseleistungen für denselben Reisezweck. -/
structure Kombination where
  /-- Die Arten der enthaltenen Reiseleistungen (Mehrfachnennung egal). -/
  arten : List Art
  /-- Die Leistungen dienen demselben Reisezweck (Abs 2 Z 1, Abs 5 Z 1). -/
  selbeReise : Bool := true
  /-- Die Leistungen werden in separaten Verträgen mit den jeweiligen Erbringern zugesagt (Abs 5 Z 1). -/
  separateVertraege : Bool := false
  /-- Abs 2 Z 1 lit a: von einem Unternehmer auf Wunsch oder nach Auswahl des Reisenden vor Abschluss
      eines einzigen Vertrags über sämtliche Leistungen zusammengestellt. -/
  einUnternehmerEinVertrag : Bool := false
  /-- Abs 2 Z 1 lit b sublit aa: in einer einzigen Vertriebsstelle erworben, vor der Zustimmung zur
      Zahlung ausgewählt. -/
  eineVertriebsstelleVorZahlung : Bool := false
  /-- Sublit bb: zu einem Pauschal- oder Gesamtpreis angeboten, zugesagt oder in Rechnung gestellt. -/
  gesamtpreis : Bool := false
  /-- Sublit cc: als „Pauschalreise“ oder ähnlich beworben oder zugesagt. -/
  alsPauschalreiseBeworben : Bool := false
  /-- Sublit dd: nach Abschluss eines Vertrags zusammengestellt, der ein Auswahlrecht einräumt. -/
  auswahlrechtNachVertrag : Bool := false
  /-- Sublit ee: über verbundene Online-Buchungsverfahren (Datenübermittlung, Vertrag binnen
      24 Stunden). -/
  verbundenesOnlineBuchen : Bool := false
  /-- Abs 5 Z 1 lit a: bei einem einzigen Besuch oder Kontakt getrennte Auswahl und getrennte Zahlung
      vermittelt. -/
  einKontaktGetrennteZahlung : Bool := false
  /-- Abs 5 Z 1 lit b: gezielt den Erwerb einer weiteren Reiseleistung vermittelt, Vertrag binnen
      24 Stunden. -/
  gezielteVermittlung24h : Bool := false
  /-- Abs 2 Z 2 lit a und Abs 5 Z 2: Die touristischen Leistungen machen einen erheblichen Anteil am
      Gesamtwert aus (Wertung; Vermutung ab 25 vH, `vermutungErheblich`). -/
  erheblicherAnteil : Bool := false
  /-- Abs 2 Z 2 lit a: Die touristischen Leistungen werden als wesentliches Merkmal beworben oder sind
      sonst wesentliches Merkmal (Wertung). -/
  wesentlichesMerkmal : Bool := false
  /-- Abs 2 Z 2 lit b: Die touristischen Leistungen werden erst nach Beginn der Erbringung der
      Reiseleistung nach Z 1, 2 oder 3 ausgewählt und erworben. -/
  erstNachBeginn : Bool := false
  deriving DecidableEq, Repr

/-- Einordnung der Kombination. -/
inductive Einordnung where
  /-- Pauschalreise (§ 2 Abs 2 Z 1). -/
  | pauschalreise
  /-- Verbundene Reiseleistungen (§ 2 Abs 5 Z 1). -/
  | verbundeneReiseleistungen
  /-- Weder Pauschalreise noch verbundene Reiseleistungen. -/
  | keinesDerBeiden
  deriving DecidableEq, Repr

/-- Zahl der verschiedenen Arten von Reiseleistungen. -/
def anzahlArten (k : Kombination) : Nat :=
  ([Art.befoerderung, .unterbringung, .kfzVermietung, .touristisch].filter k.arten.contains).length

/-- Eine Reiseleistungsart nach Abs 1 Z 1, 2 oder 3 kommt vor. -/
def hatHauptart (k : Kombination) : Bool :=
  k.arten.contains .befoerderung || k.arten.contains .unterbringung || k.arten.contains .kfzVermietung

/-- Es gibt genau eine Art nach Abs 1 Z 1 bis 3 und daneben touristische Leistungen (Abs 2 Z 2 und
    Abs 5 Z 2): „ausschließlich eine Reiseleistungsart nach Abs 1 Z 1, 2 oder 3 mit einer oder mehreren
    touristischen Leistungen“. -/
def nurEineHauptartMitTouristik (k : Kombination) : Bool :=
  k.arten.contains .touristisch && decide (anzahlArten k = 2) && hatHauptart k

/-- § 2 Abs 2 Z 3 und Abs 5 Z 3: Ab 25 vH des Gesamtwerts ist „in der Regel anzunehmen“, dass die
    touristischen Leistungen einen erheblichen Anteil darstellen (Vermutung; `prozent` ist der Anteil in
    vH). -/
def vermutungErheblich (prozent : Nat) : Bool := decide (25 ≤ prozent)

/-- § 2 Abs 2 Z 1: eines der Zusammenstellungsmerkmale lit a oder lit b aa bis ee liegt vor. -/
def zusammengestellt (k : Kombination) : Bool :=
  k.einUnternehmerEinVertrag || k.eineVertriebsstelleVorZahlung || k.gesamtpreis ||
    k.alsPauschalreiseBeworben || k.auswahlrechtNachVertrag || k.verbundenesOnlineBuchen

/-- § 2 Abs 2 Z 2 (und Abs 5 Z 2): die Ausnahme für eine Hauptart mit unbedeutender oder
    nachträglicher Touristik. Für Abs 5 Z 2 gilt nur lit a (Parameter `nachtraeglich := false`). -/
def touristikAusnahme (k : Kombination) (nachtraeglich : Bool) : Bool :=
  nurEineHauptartMitTouristik k &&
    ((!k.erheblicherAnteil && !k.wesentlichesMerkmal) || (nachtraeglich && k.erstNachBeginn))

/-- § 2 Abs 2 Z 1 und 2 PRG: Pauschalreise. -/
def istPauschalreise (k : Kombination) : Bool :=
  decide (2 ≤ anzahlArten k) && k.selbeReise && zusammengestellt k && !touristikAusnahme k true

/-- § 2 Abs 5 PRG: verbundene Reiseleistungen (keine Pauschalreise, separate Verträge, Vermittlung nach
    lit a oder b, Ausnahme nach Z 2 nicht erfüllt). -/
def sindVerbunden (k : Kombination) : Bool :=
  decide (2 ≤ anzahlArten k) && k.selbeReise && k.separateVertraege && !istPauschalreise k &&
    (k.einKontaktGetrennteZahlung || k.gezielteVermittlung24h) && !touristikAusnahme k false

/-- Einordnung nach § 2 Abs 2 und Abs 5 PRG. -/
def einordnung (k : Kombination) : Einordnung :=
  if istPauschalreise k then .pauschalreise
  else if sindVerbunden k then .verbundeneReiseleistungen
  else .keinesDerBeiden

/-! ## Beispiele (Nicht-Leerheit: jeder Ausgang von `einordnung`) -/

/-- Beispiele: Flug und Hotel zum Gesamtpreis: Pauschalreise; getrennt gebucht, bei einem Besuch
    ausgewählt und bezahlt: verbundene Reiseleistungen; Hotel und ein unbedeutender Ausflug (10 vH)
    bei einem Besuch: kein Fall; nur eine Art: kein Fall; Hotel mit prägendem Skipass (40 vH,
    erheblich, zu Gesamtpreis): Pauschalreise. -/
example :
    einordnung { arten := [.befoerderung, .unterbringung], gesamtpreis := true } = .pauschalreise ∧
    einordnung { arten := [.befoerderung, .unterbringung], separateVertraege := true,
                 einKontaktGetrennteZahlung := true } = .verbundeneReiseleistungen ∧
    einordnung { arten := [.unterbringung, .touristisch], separateVertraege := true,
                 einKontaktGetrennteZahlung := true } = .keinesDerBeiden ∧
    einordnung { arten := [.unterbringung], gesamtpreis := true } = .keinesDerBeiden ∧
    einordnung { arten := [.unterbringung, .touristisch], gesamtpreis := true,
                 erheblicherAnteil := vermutungErheblich 40 } = .pauschalreise ∧
    einordnung { arten := [.befoerderung, .unterbringung], separateVertraege := true } =
      .keinesDerBeiden := by
  decide

/-- Beispiel: Hotel und Skipass, Skipass erst nach Beginn des Aufenthalts erworben, bei hohem Anteil:
    keine Pauschalreise (Abs 2 Z 2 lit b). -/
example :
    einordnung { arten := [.unterbringung, .touristisch], gesamtpreis := true,
                 erheblicherAnteil := true, wesentlichesMerkmal := true, erstNachBeginn := true }
      = .keinesDerBeiden := by
  decide

/-- Befund: Wer eine Pauschalreise ist, kombiniert mindestens zwei verschiedene Arten von
    Reiseleistungen. -/
theorem pauschalreise_braucht_zwei_arten (k : Kombination) (h : istPauschalreise k = true) :
    2 ≤ anzahlArten k := by
  simp only [istPauschalreise, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1

/-- Befund: Pauschalreise und verbundene Reiseleistungen schließen einander aus. -/
theorem pauschalreise_nicht_verbunden (k : Kombination) (h : istPauschalreise k = true) :
    sindVerbunden k = false := by
  simp [sindVerbunden, h]

/-- Befund (§ 2 Abs 2 Z 3): Ab 25 vH wird ein erheblicher Anteil in der Regel angenommen, darunter
    nicht. -/
theorem vermutung_erheblich_ab_25 :
    vermutungErheblich 25 = true ∧ vermutungErheblich 24 = false ∧
    (∀ p q, p ≤ q → vermutungErheblich p = true → vermutungErheblich q = true) := by
  refine ⟨by decide, by decide, ?_⟩
  intro p q hpq hp
  simp only [vermutungErheblich, decide_eq_true_eq] at hp ⊢
  omega

end AustrianLawLean.PRG.Begriff
