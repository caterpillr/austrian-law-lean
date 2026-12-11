import AustrianLawLean.Grundlagen.WertungSchnittstelle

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
  Beurteilung selbst bleibt Parameter (`erheblicherAnteil`, eine `Wertung`).
* **Pauschalreise und verbundene Reiseleistungen schließen einander aus** (`einordnung` liefert genau
  eines; `pauschalreise_nicht_verbunden`).
* **Erheblicher Anteil und wesentliches Merkmal sind Wertungen (`einordnung_wie_bisher`, `einordnung_monoton`, `einordnung_exakt`,
  `einordnung_offen_beispiele`):** Ob die
  touristischen Leistungen einen „erheblichen Anteil“ am Gesamtwert ausmachen und ob sie „wesentliches Merkmal der Kombination“
  sind (§ 2 Abs 2 Z 2 lit a, Abs 5 Z 2), sind unbestimmte Rechtsbegriffe und daher `Wertung`en (`ja`, `nein`, `offen`;
  Voreinstellung `offen`, seit AP 209c, früher stillschweigend `false`). Sind sie offen und steht nichts anderes fest, ist die
  Einordnung `ausnahmeOffen`: weder Pauschalreise noch verbundene Reiseleistungen noch keines von beiden. Was feststeht,
  schlägt das Offene: Fehlen zwei Reiseleistungsarten oder die Zusammenstellung, ist es keine Pauschalreise; liegt die
  Ausnahme lit b (erst nach Beginn erworben) vor, scheidet die Pauschalreise aus; ist der Anteil erheblich, ist es eine
  Pauschalreise, auch wenn das wesentliche Merkmal offen ist.
* Flug und Hotel zu einem Gesamtpreis sind eine Pauschalreise; getrennt gebucht, aber bei einem Besuch
  ausgewählt und gezahlt, nur verbundene Reiseleistungen; Hotel mit Skipass ohne Bedeutung: keines von
  beiden (Beispiele bei `einordnung`).

**Annahmen:** (1) Die Arten der Reiseleistungen entscheidet der Aufrufer (Liste). (2) Der Unternehmer
(§ 2 Abs 9) steht außer Frage; die Zusammenstellungsmerkmale (lit a, lit b aa bis ee) und die
Merkmale für verbundene Reiseleistungen sind Bool-Parameter. (3) Ob ein touristischer Anteil
„erheblich“ ist und ob er „wesentliches Merkmal“ ist, ist Parameter (`Wertung`). Die Beispiele und Fälle, die eine Pauschalreise,
verbundene Reiseleistungen oder keines von beiden nennen, setzen diese beiden Wertungen ausdrücklich; bei offener Wertung ist die
Einordnung `ausnahmeOffen`.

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
      Gesamtwert aus (Wertung; Vermutung ab 25 vH, `vermutungErheblich`; Voreinstellung `offen`, nicht entschieden; seit
      AP 209c `Wertung`, früher `Bool := false`). -/
  erheblicherAnteil : Grundlagen.Wertung.Wertung := .offen
  /-- Abs 2 Z 2 lit a: Die touristischen Leistungen werden als wesentliches Merkmal beworben oder sind
      sonst wesentliches Merkmal (Wertung; Voreinstellung `offen`; seit AP 209c `Wertung`, früher `Bool := false`). -/
  wesentlichesMerkmal : Grundlagen.Wertung.Wertung := .offen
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
  /-- Offen (AP 209c): Die Kombination hat die Merkmale einer Pauschalreise oder verbundener Reiseleistungen, die Ausnahme des
      § 2 Abs 2 Z 2 lit a und Abs 5 Z 2 (touristische Leistungen ohne erheblichen Anteil und ohne wesentliches Merkmal) steht
      aber nicht fest, weil `erheblicherAnteil` oder `wesentlichesMerkmal` offen ist: weder Pauschalreise noch verbundene
      Reiseleistungen noch keines von beiden. -/
  | ausnahmeOffen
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
    vH). **Achtung:** Unter 25 vH greift die Vermutung nur nicht; das heißt nicht, dass der Anteil nicht erheblich ist (das
    bleibt offen). `Wertung.ofBool (vermutungErheblich p)` ergibt dort `nein`; das ist nur eine ausdrückliche Annahme des
    Aufrufers, keine Folge des Gesetzes. -/
def vermutungErheblich (prozent : Nat) : Bool := decide (25 ≤ prozent)

/-- § 2 Abs 2 Z 1: eines der Zusammenstellungsmerkmale lit a oder lit b aa bis ee liegt vor. -/
def zusammengestellt (k : Kombination) : Bool :=
  k.einUnternehmerEinVertrag || k.eineVertriebsstelleVorZahlung || k.gesamtpreis ||
    k.alsPauschalreiseBeworben || k.auswahlrechtNachVertrag || k.verbundenesOnlineBuchen

/-- § 2 Abs 2 Z 2 (und Abs 5 Z 2), die Ausnahme in Kleene-Form über vorberechneten Tatsachen: `n` (genau eine Hauptart mit
    Touristik, `nurEineHauptartMitTouristik`), `c` (die Ausnahme lit b: erst nach Beginn erworben, nur bei Abs 2 Z 2) und die
    beiden Wertungen `e` (erheblicher Anteil) und `w` (wesentliches Merkmal): `und n (oder (und (nicht e) (nicht w)) c)`.
    Fehlt `n`, ist die Ausnahme `nein`, auch bei offenen Wertungen; steht `c` fest, ist sie `ja`, auch bei offenen Wertungen. -/
def ausnahmeA (n c : Bool) (e w : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool n)
    (Grundlagen.Wertung.Wertung.oder
      (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.nicht e) (Grundlagen.Wertung.Wertung.nicht w))
      (Grundlagen.Wertung.Wertung.ofBool c))

/-- § 2 Abs 2 Z 2 (und Abs 5 Z 2): die Ausnahme für eine Hauptart mit unbedeutender oder
    nachträglicher Touristik, als `Wertung` (`ausnahmeA`). Für Abs 5 Z 2 gilt nur lit a (Parameter `nachtraeglich := false`). -/
def touristikAusnahmeW (k : Kombination) (nachtraeglich : Bool) : Grundlagen.Wertung.Wertung :=
  ausnahmeA (nurEineHauptartMitTouristik k) (nachtraeglich && k.erstNachBeginn) k.erheblicherAnteil k.wesentlichesMerkmal

/-- § 2 Abs 2 Z 1 und 2 PRG in Kleene-Form über der Tatsache `h` (mindestens zwei Arten, derselbe Reisezweck, Zusammenstellung)
    und der Ausnahme `a`: `und h (nicht a)`. -/
def pauschalreiseA (h : Bool) (a : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool h) (Grundlagen.Wertung.Wertung.nicht a)

/-- § 2 Abs 5 PRG in Kleene-Form über der Tatsache `h` (mindestens zwei Arten, derselbe Reisezweck, separate Verträge,
    Vermittlung nach lit a oder b), der Pauschalreise `p` und der Ausnahme `a` (nur lit a): `und h (und (nicht p) (nicht a))`. -/
def verbundenA (h : Bool) (p a : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool h)
    (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.nicht p) (Grundlagen.Wertung.Wertung.nicht a))

/-- § 2 Abs 2 Z 1 und 2 PRG: Pauschalreise, als `Wertung` (`pauschalreiseA`). -/
def pauschalreiseW (k : Kombination) : Grundlagen.Wertung.Wertung :=
  pauschalreiseA (decide (2 ≤ anzahlArten k) && k.selbeReise && zusammengestellt k) (touristikAusnahmeW k true)

/-- § 2 Abs 5 PRG: verbundene Reiseleistungen als `Wertung` (keine Pauschalreise, separate Verträge, Vermittlung nach lit a oder
    b, Ausnahme nach Z 2 nicht erfüllt; `verbundenA`). -/
def verbundenW (k : Kombination) : Grundlagen.Wertung.Wertung :=
  verbundenA (decide (2 ≤ anzahlArten k) && k.selbeReise && k.separateVertraege &&
      (k.einKontaktGetrennteZahlung || k.gezielteVermittlung24h))
    (pauschalreiseW k) (touristikAusnahmeW k false)

/-- Einordnung aus den Wertungen der beiden Prüfungen: `p` (Pauschalreise, § 2 Abs 2) entscheidet, wenn `ja`
    (`pauschalreise`) oder `offen` (`ausnahmeOffen`); bei `nein` entscheidet `v` (verbundene Reiseleistungen, Abs 5): `ja`
    (`verbundeneReiseleistungen`), `offen` (`ausnahmeOffen`), sonst `keinesDerBeiden`. -/
def einordnungVon (p v : Grundlagen.Wertung.Wertung) : Einordnung :=
  match p with
  | .ja => .pauschalreise
  | .offen => .ausnahmeOffen
  | .nein =>
    match v with
    | .ja => .verbundeneReiseleistungen
    | .offen => .ausnahmeOffen
    | .nein => .keinesDerBeiden

/-- Einordnung nach § 2 Abs 2 und Abs 5 PRG: zuerst § 2 Abs 2 (`pauschalreiseW`), dann Abs 5 (`verbundenW`), zusammengesetzt mit
    `einordnungVon`: `ja` entscheidet, `offen` ergibt `ausnahmeOffen`, `nein` geht zur nächsten Prüfung, am Ende
    `keinesDerBeiden`. Was feststeht (zu wenig Arten, keine Zusammenstellung, die Ausnahme lit b, ein erheblicher Anteil),
    schlägt die offene Wertung. -/
def einordnung (k : Kombination) : Einordnung :=
  einordnungVon (pauschalreiseW k) (verbundenW k)

/-- Die Einordnung als Kleene-Funktion über den vorberechneten Tatsachen `h1` (Pauschalreise: mindestens zwei Arten, derselbe
    Reisezweck, Zusammenstellung), `n` (genau eine Hauptart mit Touristik), `c` (erst nach Beginn erworben), `h2` (verbundene:
    separate Verträge, Vermittlung) und den Wertungen `e` und `w`; Grundlage der Beweise über `einordnung`
    (`einordnung_eq_einordnungA`). -/
def einordnungA (h1 n c h2 : Bool) (e w : Grundlagen.Wertung.Wertung) : Einordnung :=
  einordnungVon (pauschalreiseA h1 (ausnahmeA n c e w))
    (verbundenA h2 (pauschalreiseA h1 (ausnahmeA n c e w)) (ausnahmeA n false e w))

/-- **Satz:** `einordnung` ist `einordnungA` über den Tatsachen der Kombination (nur die beiden Wertungen bleiben Eingabe). -/
theorem einordnung_eq_einordnungA (k : Kombination) :
    einordnung k = einordnungA (decide (2 ≤ anzahlArten k) && k.selbeReise && zusammengestellt k)
      (nurEineHauptartMitTouristik k) k.erstNachBeginn
      (decide (2 ≤ anzahlArten k) && k.selbeReise && k.separateVertraege &&
        (k.einKontaktGetrennteZahlung || k.gezielteVermittlung24h))
      k.erheblicherAnteil k.wesentlichesMerkmal := rfl

/-! ## Beispiele (Nicht-Leerheit: jeder Ausgang von `einordnung`) -/

/-- Beispiele: Flug und Hotel zum Gesamtpreis: Pauschalreise; getrennt gebucht, bei einem Besuch
    ausgewählt und bezahlt: verbundene Reiseleistungen; Hotel und ein unbedeutender Ausflug (10 vH)
    bei einem Besuch: kein Fall (Annahme: nicht erheblich und kein wesentliches Merkmal, beide Wertungen `nein`); nur eine
    Art: kein Fall; Hotel mit prägendem Skipass (40 vH, erheblich, zu Gesamtpreis): Pauschalreise (Annahme: erheblicher Anteil
    nach der Vermutung des Abs 2 Z 3, `Wertung.ofBool (vermutungErheblich 40)`, und kein wesentliches Merkmal, `nein`). -/
example :
    einordnung { arten := [.befoerderung, .unterbringung], gesamtpreis := true } = .pauschalreise ∧
    einordnung { arten := [.befoerderung, .unterbringung], separateVertraege := true,
                 einKontaktGetrennteZahlung := true } = .verbundeneReiseleistungen ∧
    einordnung { arten := [.unterbringung, .touristisch], separateVertraege := true,
                 einKontaktGetrennteZahlung := true, erheblicherAnteil := .nein, wesentlichesMerkmal := .nein }
      = .keinesDerBeiden ∧
    einordnung { arten := [.unterbringung], gesamtpreis := true } = .keinesDerBeiden ∧
    einordnung { arten := [.unterbringung, .touristisch], gesamtpreis := true,
                 erheblicherAnteil := Grundlagen.Wertung.Wertung.ofBool (vermutungErheblich 40),
                 wesentlichesMerkmal := .nein } = .pauschalreise ∧
    einordnung { arten := [.befoerderung, .unterbringung], separateVertraege := true } =
      .keinesDerBeiden := by
  decide

/-- Beispiel: Hotel und Skipass, Skipass erst nach Beginn des Aufenthalts erworben, bei hohem Anteil:
    keine Pauschalreise (Abs 2 Z 2 lit b). -/
example :
    einordnung { arten := [.unterbringung, .touristisch], gesamtpreis := true,
                 erheblicherAnteil := .ja, wesentlichesMerkmal := .ja, erstNachBeginn := true }
      = .keinesDerBeiden := by
  decide

/-- Befund: Wer eine Pauschalreise ist, kombiniert mindestens zwei verschiedene Arten von
    Reiseleistungen. -/
theorem pauschalreise_braucht_zwei_arten (k : Kombination) (h : pauschalreiseW k = .ja) :
    2 ≤ anzahlArten k := by
  unfold pauschalreiseW pauschalreiseA at h
  cases hb : (decide (2 ≤ anzahlArten k) && k.selbeReise && zusammengestellt k) <;>
    cases ha : touristikAusnahmeW k true <;>
    simp_all [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.nicht]

/-- Befund: Pauschalreise und verbundene Reiseleistungen schließen einander aus: Steht die Pauschalreise fest, stehen
    verbundene Reiseleistungen nicht (auch nicht offen) in Frage. -/
theorem pauschalreise_nicht_verbunden (k : Kombination) (h : pauschalreiseW k = .ja) :
    verbundenW k = .nein := by
  unfold verbundenW verbundenA
  rw [h]
  generalize (decide (2 ≤ anzahlArten k) && k.selbeReise && k.separateVertraege &&
    (k.einKontaktGetrennteZahlung || k.gezielteVermittlung24h)) = b
  cases b <;> simp [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.nicht,
    Grundlagen.Wertung.Wertung.ofBool]

/-- Befund (§ 2 Abs 2 Z 3): Ab 25 vH wird ein erheblicher Anteil in der Regel angenommen, darunter
    nicht. -/
theorem vermutung_erheblich_ab_25 :
    vermutungErheblich 25 = true ∧ vermutungErheblich 24 = false ∧
    (∀ p q, p ≤ q → vermutungErheblich p = true → vermutungErheblich q = true) := by
  refine ⟨by decide, by decide, ?_⟩
  intro p q hpq hp
  simp only [vermutungErheblich, decide_eq_true_eq] at hp ⊢
  omega

/-! ## Offene Wertungen: Verhaltenserhalt, Monotonie, Exaktheit (AP 209c) -/

/-- Hilfssatz: Jeder `Bool` ist `true` oder `false` (für die Aufzählungs-Kerne). -/
theorem bool_mem (b : Bool) : b ∈ [true, false] := by cases b <;> simp

open Grundlagen.Wertung in
/-- **Kern (Verhalten wie bisher):** Für alle Tatsachen und entschiedene Wertungen (`ja` oder `nein`) stimmt `einordnungA` mit der
    früheren Bool-Fassung überein (`erheblicherAnteil`, `wesentlichesMerkmal` als `Bool`, `ja` als `true`): zuerst die
    Pauschalreise, dann die verbundenen Reiseleistungen, sonst keines von beiden. Die Atome sind: mindestens zwei Arten (a1),
    derselbe Reisezweck (sr), Zusammenstellung (zs), separate Verträge (sv), Vermittlung nach lit a (ek) oder lit b
    (gv), genau eine Hauptart mit Touristik (nh) und erst nach Beginn erworben (en). Beweis durch Aufzählen aller
    Belegungen. -/
theorem einordnungA_wie_bisher_kern :
    ∀ a1 ∈ [true, false], ∀ sr ∈ [true, false], ∀ zs ∈ [true, false], ∀ sv ∈ [true, false], ∀ ek ∈ [true, false],
    ∀ gv ∈ [true, false], ∀ nh ∈ [true, false], ∀ en ∈ [true, false], ∀ e ∈ [Wertung.ja, .nein],
    ∀ w ∈ [Wertung.ja, .nein],
      einordnungA (a1 && sr && zs) nh en (a1 && sr && sv && (ek || gv)) e w =
        (let ea := decide (e = .ja)
         let wm := decide (w = .ja)
         let ausn := fun nachtr : Bool => nh && ((!ea && !wm) || (nachtr && en))
         let pr := a1 && sr && zs && !ausn true
         let vb := a1 && sr && sv && !pr && (ek || gv) && !ausn false
         if pr then Einordnung.pauschalreise else if vb then .verbundeneReiseleistungen else .keinesDerBeiden) := by
  decide

/-- **Satz (Verhalten wie bisher):** Sind `erheblicherAnteil` und `wesentlichesMerkmal` entschieden (`ja` oder `nein`), rechnet
    `einordnung` wie die frühere Bool-Fassung (`erheblicherAnteil`, `wesentlichesMerkmal : Bool`, `ja` als `true`): zuerst
    Pauschalreise (§ 2 Abs 2), dann verbundene Reiseleistungen (Abs 5), sonst keines von beiden; die Ausnahme des Abs 2 Z 2 und
    Abs 5 Z 2 gilt bei genau einer Hauptart mit Touristik, wenn weder ein erheblicher Anteil noch ein wesentliches Merkmal
    vorliegt, bei Abs 2 zusätzlich bei Erwerb erst nach Beginn (lit b). -/
theorem einordnung_wie_bisher (k : Kombination) (he : k.erheblicherAnteil ≠ .offen) (hw : k.wesentlichesMerkmal ≠ .offen) :
    einordnung k =
      (let ea := decide (k.erheblicherAnteil = .ja)
       let wm := decide (k.wesentlichesMerkmal = .ja)
       let ausn := fun nachtr : Bool => nurEineHauptartMitTouristik k && ((!ea && !wm) || (nachtr && k.erstNachBeginn))
       let pr := decide (2 ≤ anzahlArten k) && k.selbeReise && zusammengestellt k && !ausn true
       let vb := decide (2 ≤ anzahlArten k) && k.selbeReise && k.separateVertraege && !pr &&
         (k.einKontaktGetrennteZahlung || k.gezielteVermittlung24h) && !ausn false
       if pr then Einordnung.pauschalreise else if vb then .verbundeneReiseleistungen else .keinesDerBeiden) := by
  have hmem : ∀ x : Grundlagen.Wertung.Wertung, x ≠ .offen → x ∈ [Grundlagen.Wertung.Wertung.ja, .nein] := by
    intro x hx; cases x <;> simp_all
  have := einordnungA_wie_bisher_kern (decide (2 ≤ anzahlArten k)) (bool_mem _) k.selbeReise
    (bool_mem _) (zusammengestellt k) (bool_mem _) k.separateVertraege
    (bool_mem _) k.einKontaktGetrennteZahlung (bool_mem _) k.gezielteVermittlung24h
    (bool_mem _) (nurEineHauptartMitTouristik k) (bool_mem _) k.erstNachBeginn
    (bool_mem _) _ (hmem _ he) _ (hmem _ hw)
  exact this

/-- Die Kombination als Eingabe: `k'` verfeinert `k`, wenn es sich nur in den beiden Wertungen `erheblicherAnteil` und
    `wesentlichesMerkmal` unterscheidet und diese verfeinert; entschieden heißt: keine der beiden ist `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Kombination :=
  ⟨fun k k' => ∃ e w, k' = { k with erheblicherAnteil := e, wesentlichesMerkmal := w } ∧
      Grundlagen.Wertung.Wertung.Verfeinert k.erheblicherAnteil e ∧
      Grundlagen.Wertung.Wertung.Verfeinert k.wesentlichesMerkmal w,
   fun k => k.erheblicherAnteil ≠ .offen ∧ k.wesentlichesMerkmal ≠ .offen⟩

/-- Die Einordnung als flacher Ergebnistyp mit dem Offen-Ausgang `Einordnung.ausnahmeOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Einordnung :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Einordnung.ausnahmeOffen

open Grundlagen.Wertung in
/-- **Satz (Monotonie, `einordnungA`):** Entscheidet man `e` und `w`, verfeinert sich die Einordnung: ein offenes Ergebnis darf
    sich entscheiden, ein entschiedenes bleibt gleich. Beweis durch Aufzählen aller Belegungen. -/
theorem einordnungA_mono (h1 n c h2 : Bool) (e w e' w' : Wertung) (he : Wertung.Verfeinert e e')
    (hw : Wertung.Verfeinert w w') :
    einordnungA h1 n c h2 e w = .ausnahmeOffen ∨ einordnungA h1 n c h2 e w = einordnungA h1 n c h2 e' w' := by
  unfold Wertung.Verfeinert at he hw
  cases h1 <;> cases n <;> cases c <;> cases h2 <;> cases e <;> cases w <;> cases e' <;> cases w' <;>
    simp_all [einordnungA, einordnungVon, pauschalreiseA, verbundenA, ausnahmeA, Wertung.und, Wertung.nicht, Wertung.oder,
      Wertung.ofBool]

/-- **Satz (Monotonie, `einordnung`, Schnittstelle):** Entscheidet man `erheblicherAnteil` und `wesentlichesMerkmal`, verfeinert
    sich die Einordnung (`einordnungA_mono`); ein entschiedenes Ergebnis bleibt, wie auch immer man die offenen Wertungen
    entscheidet (`Grundlagen.WertungSchnittstelle.Monoton.bestimmt_bleibt`). -/
theorem einordnung_monoton : Grundlagen.WertungSchnittstelle.Monoton einordnung := by
  rintro k _ ⟨e, w, rfl, he, hw⟩
  rw [einordnung_eq_einordnungA, einordnung_eq_einordnungA]
  exact einordnungA_mono _ _ _ _ _ _ _ _ he hw

open Grundlagen.Wertung in
/-- **Kern (Exaktheit):** Ist `einordnungA` offen, gibt es zwei Verfeinerungen von `e` und `w` aus `ja` und `nein` mit
    entschiedenen, verschiedenen Einordnungen. Der Ausdruck ist nicht read-once (`e` und `w` kommen über die Pauschalreise und
    die Ausnahme mehrfach vor), deshalb durch Aufzählen aller Belegungen. -/
theorem einordnungA_exakt_kern :
    ∀ h1 ∈ [true, false], ∀ n ∈ [true, false], ∀ c ∈ [true, false], ∀ h2 ∈ [true, false],
    ∀ e ∈ [Wertung.ja, .nein, .offen], ∀ w ∈ [Wertung.ja, .nein, .offen],
      einordnungA h1 n c h2 e w = .ausnahmeOffen →
      ∃ x ∈ [Wertung.ja, .nein], ∃ y ∈ [Wertung.ja, .nein], ∃ x' ∈ [Wertung.ja, .nein], ∃ y' ∈ [Wertung.ja, .nein],
        (e = .offen ∨ e = x) ∧ (w = .offen ∨ w = y) ∧ (e = .offen ∨ e = x') ∧ (w = .offen ∨ w = y') ∧
        einordnungA h1 n c h2 x y ≠ .ausnahmeOffen ∧ einordnungA h1 n c h2 x' y' ≠ .ausnahmeOffen ∧
        einordnungA h1 n c h2 x y ≠ einordnungA h1 n c h2 x' y' := by
  decide

/-- **Satz (Exaktheit, `einordnung`, Schnittstelle):** Ist die Einordnung `ausnahmeOffen`, gibt es zwei Verfeinerungen der beiden
    Wertungen mit entschiedenen, verschiedenen Einordnungen (`einordnungA_exakt_kern`). Damit ist die Einordnung offen genau dann,
    wenn zwei Entscheidungen der Wertungen verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem einordnung_exakt : Grundlagen.WertungSchnittstelle.Exakt einordnung := by
  intro k ho
  have ho' : einordnung k = .ausnahmeOffen := Decidable.of_not_not ho
  rw [einordnung_eq_einordnungA] at ho'
  have hmem : ∀ x : Grundlagen.Wertung.Wertung, x ∈ [Grundlagen.Wertung.Wertung.ja, .nein, .offen] := by
    intro x; cases x <;> simp
  obtain ⟨x, -, y, -, x', -, y', -, hx, hy, hx', hy', n1, n2, n3⟩ :=
    einordnungA_exakt_kern _ (bool_mem _) _ (bool_mem _) _ (bool_mem _) _
      (bool_mem _) _ (hmem k.erheblicherAnteil) _ (hmem k.wesentlichesMerkmal) ho'
  refine ⟨{ k with erheblicherAnteil := x, wesentlichesMerkmal := y },
    { k with erheblicherAnteil := x', wesentlichesMerkmal := y' }, ⟨x, y, rfl, hx, hy⟩, ⟨x', y', rfl, hx', hy'⟩, ?_, ?_, ?_⟩
  · show einordnung { k with erheblicherAnteil := x, wesentlichesMerkmal := y } ≠ .ausnahmeOffen
    exact n1
  · show einordnung { k with erheblicherAnteil := x', wesentlichesMerkmal := y' } ≠ .ausnahmeOffen
    exact n2
  · show ¬ (einordnung { k with erheblicherAnteil := x, wesentlichesMerkmal := y } = .ausnahmeOffen ∨
      einordnung { k with erheblicherAnteil := x, wesentlichesMerkmal := y } =
        einordnung { k with erheblicherAnteil := x', wesentlichesMerkmal := y' })
    exact fun h => h.elim n1 n3

/-- **Satz (Monotonie und Exaktheit, `einordnung`, Schnittstelle):** `einordnung_monoton` und `einordnung_exakt`. -/
theorem einordnung_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton einordnung ∧ Grundlagen.WertungSchnittstelle.Exakt einordnung :=
  ⟨einordnung_monoton, einordnung_exakt⟩

/-- **Beispiele (offene Wertungen, AP 209c):** Hotel und Skipass zum Gesamtpreis: Sind `erheblicherAnteil` und
    `wesentlichesMerkmal` offen (die Voreinstellung), ist die Einordnung `ausnahmeOffen`; mit erheblichem Anteil (`ja`) steht die
    Pauschalreise fest (die Ausnahme scheitert schon an einer Wertung), mit `nein` und offenem Merkmal bleibt es offen. Was feststeht,
    schlägt die offene Wertung: Erwerb erst nach Beginn (Abs 2 Z 2 lit b) ergibt `keinesDerBeiden`, nur eine Art oder keine
    Zusammenstellung ebenso. Bei getrennt gebuchten Leistungen (Abs 5) ist es ebenso offen; lit b gilt dort nicht, deshalb bleibt
    es trotz Erwerb nach Beginn offen. -/
theorem einordnung_offen_beispiele :
    let touri : Kombination := { arten := [.unterbringung, .touristisch], gesamtpreis := true }
    let getrennt : Kombination :=
      { arten := [.unterbringung, .touristisch], separateVertraege := true, einKontaktGetrennteZahlung := true }
    (({ arten := [] } : Kombination).erheblicherAnteil = .offen ∧
      ({ arten := [] } : Kombination).wesentlichesMerkmal = .offen) ∧
    einordnung touri = .ausnahmeOffen ∧
    einordnung { touri with erheblicherAnteil := .ja } = .pauschalreise ∧
    einordnung { touri with wesentlichesMerkmal := .ja } = .pauschalreise ∧
    einordnung { touri with erheblicherAnteil := .nein } = .ausnahmeOffen ∧
    einordnung { touri with erheblicherAnteil := .nein, wesentlichesMerkmal := .nein } = .keinesDerBeiden ∧
    einordnung { touri with erstNachBeginn := true } = .keinesDerBeiden ∧
    einordnung { touri with arten := [.unterbringung] } = .keinesDerBeiden ∧
    einordnung { touri with gesamtpreis := false } = .keinesDerBeiden ∧
    einordnung getrennt = .ausnahmeOffen ∧
    einordnung { getrennt with erheblicherAnteil := .ja } = .verbundeneReiseleistungen ∧
    einordnung { getrennt with erstNachBeginn := true } = .ausnahmeOffen ∧
    einordnung { getrennt with erheblicherAnteil := .nein, wesentlichesMerkmal := .nein } = .keinesDerBeiden := by
  decide

end AustrianLawLean.PRG.Begriff
