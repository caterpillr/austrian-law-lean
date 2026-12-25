import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Uhrzeit

/-!
# Wiener Wettengesetz: Spielerschutz, Betrieb und Strafen

Fassung: RIS, Wiener Landesrecht, geltende Fassung am 13. Dezember 2026 (Gesetzesnummer 20000511, Wiener Wettengesetz).

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 13 Abs 3** (`LWI40014285`): „In Betriebsstätten ohne Wettannahmeschalter dürfen Wettterminals weiters nicht a) Einsätze von
  mehr als 50 € pro Wette zulassen; b) mit Wertkarten benutzbar gemacht werden; c) auf andere Weise als durch Eingabe von Bargeld
  benutzbar gemacht werden.“
* **§ 16a** (`LWI40012695`): „Es dürfen nur Wetten abgeschlossen oder vermittelt werden, welche a) mit maximal neun anderen Wetten
  kombiniert abgeschlossen werden sollen; b) in der Zukunft beginnende sportliche Veranstaltungen zum Gegenstand haben,
  ausgenommen Livewetten auf Teilergebnisse oder das Endergebnis.“
* **§ 18 Abs 1 Satz 1** (`LWI40012704`): „Jede Wettunternehmerin und jeder Wettunternehmer darf in Betriebsstätten in der Zeit von
  06.00 bis 24.00 Uhr gewerbsmäßig tätig sein.“
* **§ 19 Abs 1, 2, 5, 6** (`LWI40012705`, gekürzt): „(1) Die Teilnahme an einer Wette darf nur volljährigen und nicht
  selbstgesperrten Personen ermöglicht werden. (2) […] In Betriebsstätten ohne ständige Aufsicht durch verantwortliche Personen
  der Wettunternehmerin oder des Wettunternehmers oder durch diese oder diesen selbst muss durch geeignete Maßnahmen
  sichergestellt werden, dass bereits der Zutritt zur Betriebsstätte nur volljährigen und nicht selbstgesperrten Personen
  ermöglicht wird. […] (5) Jede Person kann sich von der Teilnahme an einer Wette in Betriebsstätten mit oder ohne Wettterminals
  selbst sperren lassen (Selbstsperre). […] Diese schriftliche Mitteilung ist ab ihrem Einlangen bei der Behörde unwiderruflich.
  (6) Eine Aufhebung der Sperre gemäß Abs. 5 ist frühestens nach zwei Jahren und nur auf Verlangen der gesperrten Person durch die
  Behörde möglich.“
* **§ 19 Abs 8** (gekürzt): „In Betriebsstätten, in denen der Kleinhandel mit Tabakerzeugnissen stattfindet (ausgenommen in
  Gaststätten), gelten die Bestimmungen des Abs. 1 zweiter Fall sowie Abs. 2 bis 7 und 9 nicht, wenn 1. das äußere Erscheinungsbild
  nicht dem eines Wettlokals entspricht, 2. der Umsatz durch Handelstätigkeiten (Tabakwaren, Printmedien, etc.) den Umsatz durch
  den Abschluss von Wetten überwiegt, 3. Wettkundinnen und Wettkunden nur ein kurzes Verweilen im Betrieb gestattet und ihnen
  keine Sitzmöglichkeit zur Verfügung gestellt wird, 4. der Wetteinsatz pro Person und Aufenthalt im Betrieb 50 € nicht übersteigt
  , 5. im Betrieb der Abschluss von Livewetten nicht angeboten wird und 6. im Betrieb kein Wettterminal aufgestellt ist.“
* **§ 21d Abs 1 lit b** (`LWI40014288`): „bei Wetteinsätzen, die pro Wettabschluss oder in Kombination von zeitnah hintereinander
  getätigten Wettabschlüssen einen Geldbetrag von 1.000 € übersteigen, sowie bei Wettgewinnen, die pro Gewinn oder in Kombination
  mehrerer zeitnah hintereinander erhaltener Gewinne einen Geldbetrag von 2.000 € übersteigen“
* **§ 24 Abs 1 Satz 1, Abs 3** (`LWI40014291`, gekürzt): „Eine Verwaltungsübertretung begeht und ist - sofern die Tat nicht den
  Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet - von der Behörde mit einer Geldstrafe
  bis 22.000 € und im Falle der Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu 6 Wochen zu bestrafen, wer 1. die
  Tätigkeit als Wettunternehmerin oder Wettunternehmer ohne aufrechte Bewilligung nach § 3 ausübt […]“ und „(3) Für die
  Verwaltungsübertretungen nach § 24 Abs. 1 Z 1, 16 und 17 beträgt die Mindeststrafe 2.200 €.“
* **§ 25 Abs 1 Z 1 und 4** (`LWI40012683`): „Verboten ist die Ausübung der Tätigkeit als Wettunternehmerin und Wettunternehmer 1.
  mit Personen, die das 18. Lebensjahr noch nicht vollendet haben; […] 4. während eines laufenden Ereignisses (Livewetten),
  ausgenommen Livewetten auf Teilergebnisse oder das Endergebnis.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (nur VwGH, im RIS unter „WettenG Wr 2016“): `ris.py judikatur "WettenG Wr §25"` (32 Treffer, 10 gezeigt), `"WettenG Wr §19"`
(46 Treffer, 10 gezeigt), `"WettenG Wr §24"` (46 Treffer, 10 gezeigt). Gelesen sind die Rechtssätze (RS), nicht die Volltexte.
Die zitierten Entscheidungen betreffen die Fassung vor und nach LGBl. Nr. 40/2018 (Z 5 heißt nunmehr Z 4).

* **Livewetten.** Der Gesetzeswortlaut nimmt „Livewetten auf Teilergebnisse oder das Endergebnis“ aus. Der VwGH legt aus:
  * Ro 2022/02/0003 (19. 11. 2024), ECLI:AT:VWGH:2024:RO2022020003.J03: »Bei einer Handicapwette handelt es sich nicht um eine
    zulässige Wette auf ein End- oder Teilergebnis iSd. § 25 Wr WettenG 2016, sondern um eine Wette auf ein fiktives, von einem
    solchen Ergebnis abgeleitetes Ergebnis.«
  * Ro 2022/02/0003, ECLI …J04: Die Over/Under-Wette auf die insgesamt erzielten Tore »bezieht sich […] nicht auf ein nach den
    Regeln des Fußballspiels vorgesehenes Ergebnis, sondern auf ein davon abgeleitetes Ergebnis und sind als unzulässige
    Livewetten […] zu qualifizieren.«
  * Ro 2022/02/0003, ECLI …J02: »Bei der Wette ‚Wer steigt auf?‘ in einem K.-o.-System, in dem der Sieger des Spiels automatisch
    aufsteigt, handelt es sich um eine zulässige Livewette auf das Endergebnis«.
  * Ro 2022/02/0006 (14. 3. 2024), ECLI:AT:VWGH:2024:RO2022020006.J02: »Wetten auf ‚Wer gewinnt die 2. Halbzeit?‘ konkret
    bezeichneter Fußballspiele sind zulässig, weil es sich beim Ergebnis der zweiten Halbzeit um ein zulässiges Teilergebnis […]
    handelt«.
  * Ra 2022/02/0095 (27. 5. 2025), ECLI:AT:VWGH:2025:RA2022020095.L02: »die hier in Rede stehenden, vom Wiener Wettengesetz
    verbotenen Livewetten auf Zwischenergebnisse („Wer erzielt den 15. Punkt in Satz 4?“ einer laufenden Tischtennispartie)«.
  Modell: `Livewette`, `Livewette.zulaessig`, `livewette_zulaessig_gdw`. Die Zuordnung einer konkreten Wette zu einem Gegenstand
  ist Anwendung außerhalb des Modells.
* **Ständige Aufsicht (§ 19 Abs 2).** Ra 2022/02/0141 (15. 9. 2022), ECLI:AT:VWGH:2022:RA2022020141.L03: Das Verwaltungsgericht habe bereits die Auffassung vertreten, »dass die Anwesenheit von geschulten Mitarbeitern der Wettunternehmerin keine ständige Aufsicht im Sinn von § 19 Abs. 2 Wr WettenG 2016 darstellt«; der VwGH habe diese Rechtsauffassung »unter Hinweis auf den
  insofern klaren Gesetzeswortlaut« (Ro 2020/02/0005 bis 0007) bestätigt. Modell: `Aufsicht`, `staendigeAufsicht`.
* **Wettannahmeschalter (§ 13 Abs 3).** Ro 2021/02/0004 (19. 10. 2023), ECLI:AT:VWGH:2023:RO2021020004.J02: Zum Vorliegen eines Wettannahmeschalters werde »nicht darauf abgestellt, ob dieser vom Wettunternehmer oder dessen Personal betrieben wird«; für
  eine Analogie bleibe im Verwaltungsstrafrecht kein Raum. Modell: `Terminal.wettannahmeschalter` ist eine Tatsache ohne Bezug
  auf den Bediener.
* **Zutrittskontrolle (§ 19 Abs 2).** Ra 2022/02/0136 (21. 3. 2024), ECLI:AT:VWGH:2024:RA2022020136.L01, Stammrechtssatz zur Stammfassung: Ungehorsamsdelikt; es komme darauf an, dass die Wettunternehmerin oder der Wettunternehmer »nicht in geeigneter
  Weise dafür sorgt«, dass der Zutritt nur Volljährigen, die sich ausweisen, und nicht Gesperrten ermöglicht wird. (Nicht
  modelliert: ob Maßnahmen „geeignet“ sind.)
* **VwGH 11. 12. 2025, Ro 2024/02/0010** (ECLI:AT:VWGH:2025:RO2024020010.J09, RS J09): »Die Anwesenheit verantwortlicher Personen der
  Wettunternehmerin oder dieser selbst ist lediglich für die in § 19 Abs. 2 Wiener Wettengesetz in der Fassung LGBl. Nr. 40/2018 vorgenommene
  Unterscheidung zwischen einer Betriebsstätte mit ständiger Aufsicht und einer Betriebsstätte ohne ständige Aufsicht von Bedeutung«.

## Befunde

* **Livewetten (`livewette_zulaessig_gdw`, ausgewiesen: entfaltet die Definition; der Gehalt liegt in der Rechtsprechung):** Zulässig sind genau die Livewetten auf das Ergebnis des Ereignisses selbst
  (Endergebnis, Teilergebnis nach den Spielregeln, Aufsteiger im K.-o.-System); jede abgeleitete oder feinere Wette (Handicap,
  Over/Under, Zwischenergebnis) ist es nicht.
* **Zusammenrechnung bei § 21d (`einzelbetrag_loest_aus`, `summe_unter_schwelle`, `sorgfaltspflicht_monoton`):** Ein einzelner
  Einsatz über 1 000 Euro löst die Sorgfaltspflicht ohne Rücksicht auf „zeitnah“ aus; liegt auch die Summe aller Beträge nicht
  darüber, besteht sie nie. Dazwischen (jeder Betrag für sich darunter, die Summe darüber) entscheidet allein die Wertung „zeitnah“,
  und `offen` bleibt `offen`. Wer Einsätze aufteilt, bleibt daher erfasst, wenn sie zeitnah sind.
* **Tabakfachgeschäfte (`ausnahmeGilt_monoton`, Beispiele):** Nach dem Wortlaut des Abs 8 nimmt die Ausnahme nur den zweiten
  Fall des Abs 1 (nicht selbstgesperrt) und Abs 2 bis 7 aus, nicht den ersten Fall (volljährig); eine gesperrte volljährige Person
  darf also nach dem Wortlaut in einer Trafik, die alle sechs Voraussetzungen erfüllt, teilnehmen, ein Minderjähriger nie. Wie das
  zu Abs 5 („unwiderruflich“) passt, ist eine Auslegungsfrage, die das Modell nicht entscheidet. Z 1 und Z 3 (Erscheinungsbild,
  „kurzes Verweilen“) sind Wertungen; fehlt feststehend eine andere Voraussetzung (Terminal, Sitzmöglichkeit, Livewetten,
  Einsatz über 50 Euro, Handelsumsatz nicht größer), ist die Ausnahme `nein`, auch wenn die Wertungen offen sind.
* **Terminals (`ohne_schalter_hoechstens_fuenfzig`, `mit_schalter_zulaessig`; beide ausgewiesen: entfalten die Definition von `Terminal.zulaessig`):** Ohne Wettannahmeschalter ist ein Terminal nur bis 50 Euro je Wette
  zulässig; mit Schalter ist es nach Abs 3 immer zulässig (die übrigen Voraussetzungen des § 13 sind nicht modelliert).
* **Strafrahmen (`mindest_nie_ueber_hoechst`, `mindeststrafe_ein_zehntel`; beide ausgewiesen: rechnen die festen Konstanten der Definition nach):** Die Mindeststrafe von 2 200 Euro für Z 1, 16 und 17 ist genau
  ein Zehntel der Höchststrafe von 22 000 Euro; keine Mindeststrafe liegt über der Höchststrafe.

**Annahmen:** Beträge in Cent; Teilnahme prüft das Alter zuerst, dann die Sperre; Fristen nach der Klemmregel von `Datum.plusJahre`.

## Nicht modelliert

* Abs 1 Z 14 qualifiziert (§ 24 Abs 7: bis zum Zweifachen der Gewinne oder bis zu einer Million Euro) und die Haftung
  juristischer Personen (Abs 8, 9), Verfall (Abs 2), Verjährung, Strafbemessung im Rahmen.
* § 19 Abs 2 (geeignete Zutrittskontrolle), Abs 3 (Aufbewahrung von sieben Jahren), Abs 4, 7, 9; die Selbstsperre selbst
  (Mitteilung, Datenübermittlung § 26); § 15 (Wettreglement), § 16 und § 20 (Wettbuch, Wettschein), § 17; § 21 bis 21c, 21e bis 21i
  (Geldwäscheprävention außer der Schwelle des § 21d Abs 1 lit b); § 25 Abs 1 Z 2 und 3 und Abs 2 (verbotene Inhalte, Hunderennen).
* Die technischen Anforderungen an Wettterminals (§ 13 Abs 2) und die Stilllegung von Wettterminals (§ 14).
* Die Verlängerung der Öffnungszeiten auf Antrag aus Anlass internationaler sportlicher Großereignisse (§ 18 Abs 1 Satz 2):
  `betriebszeitErlaubt` gibt nur die Regelzeit des Satzes 1 wieder.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 16a, 18, 19, 21d, 24, 25 Wiener Wettengesetz, VwGH Ro 2022/02/0003, Ra 2022/02/0141 | `livewette_zulaessig_gdw`, `ausnahmeGilt_monoton`, `einzelbetrag_loest_aus`, `summe_unter_schwelle`

namespace AustrianLawLean.WrWettG.Spielerschutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 19 Abs 1, § 25 Abs 1 Z 1: Teilnahme nur für Volljährige und nicht Selbstgesperrte -/

/-- Volljährig im Sinn des § 19 Abs 1 und § 25 Abs 1 Z 1: das 18. Lebensjahr vollendet (§ 25 Abs 1 Z 1: „die das 18.
    Lebensjahr noch nicht vollendet haben“). **Lesart:** Vollendung zählt ab Beginn des Geburtstags (§ 903 ABGB, `Datum.vollendetAmAnfang`). -/
def volljaehrig (geburtstag stichtag : Datum) : Bool := Datum.vollendetAmAnfang geburtstag stichtag 18

/-- Ausgang der Prüfung, ob eine Person an einer Wette teilnehmen darf. -/
inductive Teilnahme where
  | zulaessig
  | minderjaehrig
  | selbstgesperrt
  deriving DecidableEq, Repr

/-- § 19 Abs 1: „Die Teilnahme an einer Wette darf nur volljährigen und nicht selbstgesperrten Personen ermöglicht werden.“
    Ist die Person beides nicht, steht `minderjaehrig` vorn (Reihenfolge der Prüfung ist eine Modellentscheidung). -/
def teilnahme (geburtstag stichtag : Datum) (selbstgesperrt : Bool) : Teilnahme :=
  if !volljaehrig geburtstag stichtag then .minderjaehrig
  else if selbstgesperrt then .selbstgesperrt
  else .zulaessig

/-- Befund: Zugelassen wird genau, wer volljährig und nicht gesperrt ist. -/
theorem teilnahme_zulaessig_gdw (g s : Datum) (gesperrt : Bool) :
    teilnahme g s gesperrt = .zulaessig ↔ volljaehrig g s = true ∧ gesperrt = false := by
  unfold teilnahme
  cases h : volljaehrig g s <;> cases gesperrt <;> simp

/-- Beispiele: Geboren am 15. März 2008: am 14. März 2026 minderjährig, am 15. März 2026 volljährig (Beginn des
    Geburtstags); ein Gesperrter wird erst danach als gesperrt abgewiesen. -/
example :
    teilnahme ⟨2008, 3, 15⟩ ⟨2026, 3, 14⟩ false = .minderjaehrig ∧
    teilnahme ⟨2008, 3, 15⟩ ⟨2026, 3, 15⟩ false = .zulaessig ∧
    teilnahme ⟨2008, 3, 15⟩ ⟨2026, 3, 15⟩ true = .selbstgesperrt := by decide

/-- § 19 Abs 5 und 6: Eine Selbstsperre wird mit schriftlicher Mitteilung an die Behörde unwiderruflich; „eine Aufhebung der
    Sperre … ist frühestens nach zwei Jahren und nur auf Verlangen der gesperrten Person“ möglich. **Lesart:** Die zwei Jahre
    laufen ab dem Einlangen bei der Behörde (Abs 5 Satz 3); „nach zwei Jahren“ heißt nach Ablauf des Tages, der dem
    Einlangen zwei Jahre später entspricht (Klemmregel für den 29. Februar). -/
def aufhebungMoeglich (einlangen tag : Datum) : Bool := Datum.lt (Datum.plusJahre einlangen 2) tag

/-- Beispiele: Eingelangt am 10. Mai 2024: am 10. Mai 2026 noch nicht, am 11. Mai 2026 möglich. Eingelangt am 29. Februar
    2024: Fristtag ist der 28. Februar 2026, Aufhebung ab 1. März 2026. -/
example :
    aufhebungMoeglich ⟨2024, 5, 10⟩ ⟨2026, 5, 10⟩ = false ∧ aufhebungMoeglich ⟨2024, 5, 10⟩ ⟨2026, 5, 11⟩ = true ∧
    aufhebungMoeglich ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ = false ∧ aufhebungMoeglich ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩ = true := by
  decide

/-! ## § 19 Abs 2: ständige Aufsicht -/

/-- Wer in der Betriebsstätte aufsichtsführend anwesend ist. -/
inductive Aufsicht where
  /-- Eine verantwortliche Person im Sinn des § 5 Abs 1 lit a. -/
  | verantwortlichePerson
  /-- Die Wettunternehmerin oder der Wettunternehmer selbst. -/
  | wettunternehmerSelbst
  /-- Geschulte Mitarbeiterin oder geschulter Mitarbeiter, aber keine verantwortliche Person. -/
  | geschulterMitarbeiter
  deriving DecidableEq, Repr

/-- § 19 Abs 2 Satz 2: „ständige Aufsicht durch verantwortliche Personen der Wettunternehmerin oder des Wettunternehmers oder
    durch diese oder diesen selbst“. **Rechtsprechung:** VwGH 15. 9. 2022, Ra 2022/02/0141 (RS L03,
    ECLI:AT:VWGH:2022:RA2022020141.L03): „die Anwesenheit von geschulten Mitarbeitern der Wettunternehmerin keine ständige Aufsicht im
    Sinn von § 19 Abs. 2 Wr WettenG 2016 darstellt“; VwGH 11. 12. 2025, Ro 2024/02/0010 (RS J09, siehe Kopf). -/
def staendigeAufsicht : Aufsicht → Bool
  | .verantwortlichePerson | .wettunternehmerSelbst => true
  | .geschulterMitarbeiter => false

/-- Beispiel: Alle Ausgänge von `staendigeAufsicht`. -/
example : staendigeAufsicht .verantwortlichePerson = true ∧ staendigeAufsicht .wettunternehmerSelbst = true ∧
    staendigeAufsicht .geschulterMitarbeiter = false := by decide

/-! ## § 19 Abs 8: Ausnahme für Tabakfachgeschäfte -/

/-- Die Tatsachen und Wertungen des § 19 Abs 8. -/
structure Tabakbetrieb where
  /-- Betriebsstätte, in der der Kleinhandel mit Tabakerzeugnissen stattfindet. -/
  tabakKleinhandel : Bool
  /-- Es ist eine Gaststätte (davon ist die Ausnahme ausgenommen). -/
  gaststaette : Bool
  /-- Z 1: Das äußere Erscheinungsbild entspricht nicht dem eines Wettlokals (Wertung). -/
  erscheinungsbildKeinWettlokal : Wertung := .offen
  /-- Z 2: Umsatz durch Handelstätigkeiten (Tabakwaren, Printmedien etc.) in Cent. -/
  umsatzHandelCent : Nat
  /-- Z 2: Umsatz durch den Abschluss von Wetten in Cent (im selben Zeitraum). -/
  umsatzWettenCent : Nat
  /-- Z 3: Wettkundinnen und Wettkunden wird nur ein kurzes Verweilen gestattet (Wertung). -/
  nurKurzesVerweilen : Wertung := .offen
  /-- Z 3: Es steht eine Sitzmöglichkeit zur Verfügung. -/
  sitzmoeglichkeit : Bool
  /-- Z 4: höchster Wetteinsatz pro Person und Aufenthalt in Cent. -/
  hoechsteinsatzCent : Nat
  /-- Z 5: Es werden Livewetten angeboten. -/
  livewetten : Bool
  /-- Z 6: Es ist ein Wettterminal aufgestellt. -/
  wettterminal : Bool

/-- Steht fest, dass eine der Voraussetzungen des Abs 8 fehlt? Z 2 „überwiegt“ heißt hier: größer (**Lesart**; der
    Zeitraum des Vergleichs ist nicht modelliert), Z 4 „nicht übersteigt“: höchstens 50 Euro. -/
def Tabakbetrieb.fehltFeststehend (b : Tabakbetrieb) : Bool :=
  !b.tabakKleinhandel || b.gaststaette || decide (b.umsatzHandelCent ≤ b.umsatzWettenCent) || b.sitzmoeglichkeit ||
    decide (5000 < b.hoechsteinsatzCent) || b.livewetten || b.wettterminal

/-- § 19 Abs 8: Gilt die Ausnahme („gelten die Bestimmungen des Abs. 1 zweiter Fall sowie Abs. 2 bis 7 und 9 nicht“)?
    Fehlt feststehend eine Voraussetzung, ist die Antwort `nein`, auch wenn die Wertungen der Z 1 und 3 offen sind. -/
def ausnahmeGilt (b : Tabakbetrieb) : Wertung :=
  if b.fehltFeststehend then .nein else Wertung.und b.erscheinungsbildKeinWettlokal b.nurKurzesVerweilen

/-- Wortlaut des Abs 8: Die Ausnahme nimmt nur Abs 1 **zweiten** Fall (nicht selbstgesperrt) aus, nicht den ersten
    (volljährig). Ergebnis, ob die Teilnahme am Wettschalter dieser Betriebsstätte zulässig ist: Wer minderjährig ist, darf
    nie; wer gesperrt ist, nur, wenn die Ausnahme gilt (`ja`), sonst `nein`, bei offener Ausnahme `offen`. -/
def teilnahmeImTabakbetrieb (geburtstag stichtag : Datum) (selbstgesperrt : Bool) (b : Tabakbetrieb) : Wertung :=
  if !volljaehrig geburtstag stichtag then .nein
  else if selbstgesperrt then ausnahmeGilt b
  else .ja

/-- Eine Trafik, die alle Voraussetzungen erfüllt (für Beispiele). -/
def trafik : Tabakbetrieb where
  tabakKleinhandel := true
  gaststaette := false
  erscheinungsbildKeinWettlokal := .ja
  umsatzHandelCent := 900000
  umsatzWettenCent := 400000
  nurKurzesVerweilen := .ja
  sitzmoeglichkeit := false
  hoechsteinsatzCent := 5000
  livewetten := false
  wettterminal := false

/-- Beispiele zu den sechs Voraussetzungen, jeweils an der Grenze: 50 Euro Einsatz genügt, 50,01 nicht; Umsatz gleich
    (nicht überwiegend) genügt nicht, ein Cent mehr genügt. -/
example :
    ausnahmeGilt trafik = .ja ∧
    ausnahmeGilt { trafik with hoechsteinsatzCent := 5001 } = .nein ∧
    ausnahmeGilt { trafik with umsatzHandelCent := 400000 } = .nein ∧
    ausnahmeGilt { trafik with umsatzHandelCent := 400001 } = .ja ∧
    ausnahmeGilt { trafik with sitzmoeglichkeit := true } = .nein ∧
    ausnahmeGilt { trafik with livewetten := true } = .nein ∧
    ausnahmeGilt { trafik with wettterminal := true } = .nein ∧
    ausnahmeGilt { trafik with gaststaette := true } = .nein ∧
    ausnahmeGilt { trafik with tabakKleinhandel := false } = .nein := by
  decide

/-- Beispiel (offener Ausgang): Ist das Erscheinungsbild nicht entschieden, ist die Ausnahme offen; steht aber ein Terminal
    fest, ist sie auch bei offener Wertung `nein`. -/
example :
    ausnahmeGilt { trafik with erscheinungsbildKeinWettlokal := .offen } = .offen ∧
    ausnahmeGilt { trafik with erscheinungsbildKeinWettlokal := .offen, wettterminal := true } = .nein ∧
    ausnahmeGilt { trafik with erscheinungsbildKeinWettlokal := .nein } = .nein := by
  decide

/-- Befund: `ausnahmeGilt` ist monoton in beiden Wertungen (Schnittstelle `Grundlagen.WertungSchnittstelle`). -/
theorem ausnahmeGilt_monoton (b : Tabakbetrieb) :
    WertungSchnittstelle.Monoton (fun p : Wertung × Wertung =>
      ausnahmeGilt { b with erscheinungsbildKeinWettlokal := p.1, nurKurzesVerweilen := p.2 }) := by
  intro a a' h
  have h1 : Wertung.Verfeinert a.1 a'.1 := h.1
  have h2 : Wertung.Verfeinert a.2 a'.2 := h.2
  have e : ∀ w1 w2 : Wertung, ({ b with erscheinungsbildKeinWettlokal := w1, nurKurzesVerweilen := w2 } : Tabakbetrieb).fehltFeststehend =
      b.fehltFeststehend := fun _ _ => rfl
  simp only [ausnahmeGilt, e]
  by_cases hf : b.fehltFeststehend = true
  · simp only [hf, ite_true]
    exact Or.inr rfl
  · simp only [hf]
    exact Wertung.und_mono h1 h2

/-- Befund (Wortlaut des Abs 8): Eine gesperrte, volljährige Person darf in einer Trafik, die die Ausnahme erfüllt,
    teilnehmen, in einer gleichartigen mit Wettterminal nicht; eine minderjährige nie. Das folgt aus dem Wortlaut („Abs. 1
    zweiter Fall sowie Abs. 2 bis 7“, nicht der erste Fall); ob die Selbstsperre dort wirksam bleibt (Abs 5: „unwiderruflich“),
    ist eine Auslegungsfrage, die das Modell nicht entscheidet. -/
example :
    teilnahmeImTabakbetrieb ⟨2000, 1, 1⟩ ⟨2026, 12, 13⟩ true trafik = .ja ∧
    teilnahmeImTabakbetrieb ⟨2000, 1, 1⟩ ⟨2026, 12, 13⟩ true { trafik with wettterminal := true } = .nein ∧
    teilnahmeImTabakbetrieb ⟨2000, 1, 1⟩ ⟨2026, 12, 13⟩ false { trafik with wettterminal := true } = .ja ∧
    teilnahmeImTabakbetrieb ⟨2010, 1, 1⟩ ⟨2026, 12, 13⟩ true trafik = .nein := by
  decide

/-! ## § 13 Abs 3: Wettterminals ohne Wettannahmeschalter -/

/-- Ein Wettterminal in einer Betriebsstätte. -/
structure Terminal where
  /-- Die Betriebsstätte hat einen Wettannahmeschalter (gleich, wer ihn bedient: VwGH 19. 10. 2023, Ro 2021/02/0004). -/
  wettannahmeschalter : Bool
  /-- Höchster zugelassener Einsatz pro Wette in Cent. -/
  hoechsteinsatzCent : Nat
  /-- Mit Wertkarten benutzbar. -/
  mitWertkarte : Bool
  /-- Auf andere Weise als durch Eingabe von Bargeld benutzbar. -/
  andereZahlungsart : Bool

/-- § 13 Abs 3: In Betriebsstätten ohne Wettannahmeschalter dürfen Wettterminals nicht Einsätze von mehr als 50 Euro pro Wette
    zulassen, nicht mit Wertkarten und nicht auf andere Weise als durch Bargeld benutzbar sein. **Rechtsprechung:** VwGH
    19. 10. 2023, Ro 2021/02/0004 (RS J02, ECLI:AT:VWGH:2023:RO2021020004.J02): „zum Vorliegen eines Wettannahmeschalters nicht darauf
    abgestellt, ob dieser vom Wettunternehmer oder dessen Personal betrieben wird“. -/
def Terminal.zulaessig (t : Terminal) : Bool :=
  t.wettannahmeschalter || (decide (t.hoechsteinsatzCent ≤ 5000) && !t.mitWertkarte && !t.andereZahlungsart)

/-- Beispiele (Grenzen): 50 Euro ja, 50,01 Euro nein; mit Schalter beliebig; Wertkarte nein. -/
example :
    ({ wettannahmeschalter := false, hoechsteinsatzCent := 5000, mitWertkarte := false, andereZahlungsart := false } : Terminal).zulaessig = true ∧
    ({ wettannahmeschalter := false, hoechsteinsatzCent := 5001, mitWertkarte := false, andereZahlungsart := false } : Terminal).zulaessig = false ∧
    ({ wettannahmeschalter := true, hoechsteinsatzCent := 99999999, mitWertkarte := true, andereZahlungsart := true } : Terminal).zulaessig = true ∧
    ({ wettannahmeschalter := false, hoechsteinsatzCent := 100, mitWertkarte := true, andereZahlungsart := false } : Terminal).zulaessig = false ∧
    ({ wettannahmeschalter := false, hoechsteinsatzCent := 100, mitWertkarte := false, andereZahlungsart := true } : Terminal).zulaessig = false := by
  decide

/-- Befund (ausgewiesen: entfaltet `Terminal.zulaessig`): Mit Wettannahmeschalter ist ein Terminal nach Abs 3 immer zulässig, gleich wie hoch der Einsatz ist und wie es bedient wird. -/
theorem mit_schalter_zulaessig (t : Terminal) (h : t.wettannahmeschalter = true) : t.zulaessig = true := by
  simp [Terminal.zulaessig, h]

/-- Befund (ausgewiesen: entfaltet `Terminal.zulaessig`): Ohne Wettannahmeschalter gilt die 50-Euro-Grenze: Ist ein Terminal ohne Schalter zulässig, ist sein Höchsteinsatz höchstens
    50 Euro. -/
theorem ohne_schalter_hoechstens_fuenfzig (t : Terminal) (h : t.wettannahmeschalter = false) (z : t.zulaessig = true) :
    t.hoechsteinsatzCent ≤ 5000 := by
  unfold Terminal.zulaessig at z
  simp [h] at z
  exact z.1.1

/-! ## § 16a und § 25: Kombiwetten und Livewetten -/

/-- § 16a lit a: Es dürfen nur Wetten abgeschlossen oder vermittelt werden, die „mit maximal neun anderen Wetten kombiniert“
    werden. -/
def kombiZulaessig (andereWetten : Nat) : Bool := decide (andereWetten ≤ 9)

/-- Beispiel (Grenze): neun andere Wetten zulässig, zehn nicht. -/
example : kombiZulaessig 9 = true ∧ kombiZulaessig 10 = false := by decide

/-- Gegenstände einer Wette während eines laufenden Ereignisses (Livewette), nach der Rechtsprechung zu § 25 Abs 1 Z 4
    (früher Z 5) und § 16a lit b. Die Zuordnung einer konkreten Wette zu einem dieser Gegenstände ist eine Anwendung außerhalb
    des Modells. -/
inductive Livewette where
  /-- Endergebnis des Ereignisses. -/
  | endergebnis
  /-- Ein nach den Regeln des Spiels vorgesehenes Teilergebnis (etwa die 2. Halbzeit; im Tennis der Satz). -/
  | teilergebnisNachSpielregeln
  /-- „Wer steigt auf?“ im K.-o.-System, in dem der Sieger des Spiels automatisch aufsteigt. -/
  | aufsteigerImKoSystem
  /-- Handicapwette. -/
  | handicap
  /-- Over/Under-Wette auf die Summe der Tore. -/
  | overUnderTore
  /-- Zwischenergebnis unterhalb des kleinsten Teilergebnisses (etwa „Wer erzielt den 15. Punkt in Satz 4?“). -/
  | zwischenergebnis
  deriving DecidableEq, Repr

/-- Ist eine Livewette auf diesen Gegenstand nach § 25 Abs 1 Z 4 zulässig? Belege (alle als Rechtssätze des VwGH im RIS):
    Endergebnis und Teilergebnis zulässig (Gesetzeswortlaut: „ausgenommen Livewetten auf Teilergebnisse oder das Endergebnis“);
    „Wer gewinnt die 2. Halbzeit?“ zulässiges Teilergebnis (Ro 2022/02/0006, 14. 3. 2024, RS J02); „Wer steigt auf?“ im
    K.-o.-System zulässige Livewette auf das Endergebnis (Ro 2022/02/0003, 19. 11. 2024, RS J02); Handicapwette „nicht um eine
    zulässige Wette auf ein End- oder Teilergebnis“ (Ro 2022/02/0003, RS J03); Over/Under-Wette auf die Gesamttore »unzulässige
    Livewetten« (Ro 2022/02/0003, RS J04); „Livewetten auf Zwischenergebnisse“ vom Gesetz verboten (Ra 2022/02/0095, 27. 5. 2025,
    RS L02, am Beispiel einer Tischtennispartie). -/
def Livewette.zulaessig : Livewette → Bool
  | .endergebnis | .teilergebnisNachSpielregeln | .aufsteigerImKoSystem => true
  | .handicap | .overUnderTore | .zwischenergebnis => false

/-- Befund (ausgewiesen, er entfaltet die Definition von `Livewette.zulaessig`): Zulässig sind genau die Livewetten auf das Ergebnis des
    Ereignisses selbst (Endergebnis, Teilergebnis, Aufsteiger im K.-o.-System); jede abgeleitete oder feinere Wette (Handicap, Over/Under,
    Zwischenergebnis) ist es nicht. Der Gehalt liegt in der Rechtsprechung, die die Definition belegt. -/
theorem livewette_zulaessig_gdw (g : Livewette) :
    g.zulaessig = true ↔ g = .endergebnis ∨ g = .teilergebnisNachSpielregeln ∨ g = .aufsteigerImKoSystem := by
  cases g <;> decide

/-- Beispiel: `Livewette.zulaessig` erreicht beide Ausgänge. -/
example : Livewette.endergebnis.zulaessig = true ∧ Livewette.handicap.zulaessig = false := by decide

/-! ## § 18 Abs 1: Betriebszeit -/

/-- § 18 Abs 1 Satz 1 (die bescheidmäßige Verlängerung aus Anlass internationaler sportlicher Großereignisse nach Satz 2 ist nicht
    modelliert): Wettunternehmerinnen und Wettunternehmer dürfen in Betriebsstätten „in der Zeit von 06.00 bis 24.00 Uhr
    gewerbsmäßig tätig sein“. Eine `Uhrzeit` liegt immer vor 24:00, die obere Grenze ist also stets eingehalten
    (Lesart: „bis 24.00 Uhr“ schließt 23:59 ein). -/
def betriebszeitErlaubt (t : Uhrzeit) : Bool := decide (6 * 60 ≤ t.minute)

/-- Beispiele (Grenzen): 5:59 nicht, 6:00 ja, 23:59 ja. -/
example : betriebszeitErlaubt (Uhrzeit.um 5 59) = false ∧ betriebszeitErlaubt (Uhrzeit.um 6 0) = true ∧
    betriebszeitErlaubt (Uhrzeit.um 23 59) = true := by decide

/-! ## § 21d Abs 1 lit b: Sorgfaltspflichten bei hohen Einsätzen und Gewinnen -/

/-- § 21d Abs 1 lit b: Sorgfaltspflichten bei Einsätzen, „die pro Wettabschluss oder in Kombination von zeitnah hintereinander
    getätigten Wettabschlüssen“ 1 000 Euro übersteigen, und bei Gewinnen über 2 000 Euro „pro Gewinn oder in Kombination mehrerer
    zeitnah hintereinander erhaltener Gewinne“. `betraege` sind die Beträge in Cent, die zusammen betrachtet werden (alle, die
    möglicherweise zeitnah liegen); ob sie zeitnah sind, ist eine Wertung. Ein einzelner Betrag über der Schwelle löst die
    Pflicht fest aus; sonst entscheidet bei Überschreiten der Summe die Wertung „zeitnah“. -/
def sorgfaltspflicht (schwelleCent : Nat) (betraege : List Nat) (zeitnah : Wertung) : Wertung :=
  if betraege.any (fun b => decide (schwelleCent < b)) then .ja
  else if schwelleCent < betraege.sum then zeitnah
  else .nein

/-- Schwelle für Wetteinsätze: 1 000 Euro. -/
def schwelleEinsatzCent : Nat := 100000

/-- Schwelle für Wettgewinne: 2 000 Euro. -/
def schwelleGewinnCent : Nat := 200000

/-- Hilfssatz: Jedes Element einer Liste natürlicher Zahlen ist höchstens ihre Summe. -/
theorem mem_le_sum {x : Nat} {xs : List Nat} (h : x ∈ xs) : x ≤ xs.sum := by
  induction xs with
  | nil => cases h
  | cons y ys ih =>
    rw [List.sum_cons]
    rcases List.mem_cons.mp h with rfl | h
    · omega
    · have := ih h
      omega

/-- Befund: Wer einen Betrag über der Schwelle hat, ist ohne Rücksicht auf „zeitnah“ erfasst (feststehend schlägt offen). -/
theorem einzelbetrag_loest_aus (schwelle : Nat) (bs : List Nat) (zeitnah : Wertung) (b : Nat) (hb : b ∈ bs)
    (h : schwelle < b) : sorgfaltspflicht schwelle bs zeitnah = .ja := by
  unfold sorgfaltspflicht
  have : bs.any (fun b => decide (schwelle < b)) = true := List.any_eq_true.mpr ⟨b, hb, by simpa using h⟩
  simp [this]

/-- Befund: Liegt auch die Summe nicht über der Schwelle, besteht keine Pflicht; mehr Aufteilen ändert daran nichts. -/
theorem summe_unter_schwelle (schwelle : Nat) (bs : List Nat) (zeitnah : Wertung) (h : bs.sum ≤ schwelle) :
    sorgfaltspflicht schwelle bs zeitnah = .nein := by
  unfold sorgfaltspflicht
  have h1 : bs.any (fun b => decide (schwelle < b)) = false := by
    rw [List.any_eq_false]
    intro b hb
    have := mem_le_sum hb
    simp
    omega
  simp [h1]
  omega

/-- Befund: Die Pflicht ist monoton in der Wertung „zeitnah“. -/
theorem sorgfaltspflicht_monoton (schwelle : Nat) (bs : List Nat) :
    WertungSchnittstelle.Monoton (fun w : Wertung => sorgfaltspflicht schwelle bs w) := by
  intro a b h
  unfold sorgfaltspflicht
  split
  · exact Or.inr rfl
  · split
    · exact h
    · exact Or.inr rfl

/-- Beispiele: Zwei Einsätze zu je 600 Euro sind je für sich unter der Schwelle, zusammen 1 200 Euro: je nach Wertung „zeitnah“
    ja, nein oder offen; ein Einsatz von 1 000,01 Euro löst für sich aus; genau 1 000 Euro nicht. -/
example :
    sorgfaltspflicht schwelleEinsatzCent [60000, 60000] .ja = .ja ∧
    sorgfaltspflicht schwelleEinsatzCent [60000, 60000] .nein = .nein ∧
    sorgfaltspflicht schwelleEinsatzCent [60000, 60000] .offen = .offen ∧
    sorgfaltspflicht schwelleEinsatzCent [100001] .nein = .ja ∧
    sorgfaltspflicht schwelleEinsatzCent [100000] .ja = .nein ∧
    sorgfaltspflicht schwelleGewinnCent [100000, 100001] .ja = .ja ∧
    sorgfaltspflicht schwelleGewinnCent [100000, 100000] .ja = .nein := by
  decide

/-! ## § 24: Strafrahmen -/

/-- § 24 Abs 1: Höchststrafe 22 000 Euro (Cent). Für Übertretungen nach Abs 1 Z 14, die schwerwiegend, wiederholt oder
    systematisch sind, gilt Abs 7 (nicht modelliert); dort kann der Rahmen höher sein. -/
def hoechststrafeCent : Nat := 2200000

/-- § 24 Abs 3: Mindeststrafe 2 200 Euro für Abs 1 Z 1, 16 und 17 (Cent), sonst keine. -/
def mindeststrafeCent (ziffer : Nat) : Nat := if ziffer = 1 ∨ ziffer = 16 ∨ ziffer = 17 then 220000 else 0

/-- § 24 Abs 1 und 3: Liegt die Geldstrafe in Cent im Grundrahmen der Ziffer 1 bis 18 des Abs 1? **Lesart:** Eine Geldstrafe ist
    mindestens ein Cent (0 ist keine Geldstrafe). -/
def imGrundrahmen (ziffer betragCent : Nat) : Bool :=
  decide (1 ≤ ziffer) && decide (ziffer ≤ 18) && decide (1 ≤ betragCent) && decide (mindeststrafeCent ziffer ≤ betragCent) &&
    decide (betragCent ≤ hoechststrafeCent)

/-- § 24 Abs 1: Ersatzfreiheitsstrafe „bis zu 6 Wochen“; **Lesart:** 6 Wochen sind 42 Tage, eine Strafe dauert mindestens einen Tag. -/
def ersatzfreiheitsstrafeZulaessig (tage : Nat) : Bool := decide (1 ≤ tage) && decide (tage ≤ 42)

/-- Befund (ausgewiesen: rechnet die Konstanten von `mindeststrafeCent` nach): Die Mindeststrafe liegt bei keiner Ziffer über der Höchststrafe. -/
theorem mindest_nie_ueber_hoechst (z : Nat) : mindeststrafeCent z ≤ hoechststrafeCent := by
  unfold mindeststrafeCent hoechststrafeCent
  split <;> omega

/-- Befund (ausgewiesen: rechnet die Konstanten nach): Die Mindeststrafe für Z 1, 16 und 17 ist genau ein Zehntel der Höchststrafe. -/
theorem mindeststrafe_ein_zehntel :
    mindeststrafeCent 1 * 10 = hoechststrafeCent ∧ mindeststrafeCent 16 * 10 = hoechststrafeCent ∧
    mindeststrafeCent 17 * 10 = hoechststrafeCent := by
  decide

/-- Beispiele (beide Seiten): Z 1 mindestens 2 200 Euro (2 199,99 nicht, 2 200 ja), Z 2 kann auch 1 Euro kosten, über 22 000 Euro
    nie im Grundrahmen, Ziffer 0 und 19 gibt es nicht, Ziffer 18 ist die letzte; 42 Tage Ersatzfreiheitsstrafe ja, 43 nein. -/
example :
    imGrundrahmen 1 219999 = false ∧ imGrundrahmen 1 220000 = true ∧ imGrundrahmen 2 100 = true ∧
    imGrundrahmen 17 220000 = true ∧ imGrundrahmen 16 100 = false ∧ imGrundrahmen 2 0 = false ∧ imGrundrahmen 2 1 = true ∧
    imGrundrahmen 2 2200000 = true ∧ imGrundrahmen 2 2200001 = false ∧ imGrundrahmen 19 220000 = false ∧
    imGrundrahmen 0 220000 = false ∧ imGrundrahmen 18 220000 = true ∧
    ersatzfreiheitsstrafeZulaessig 42 = true ∧ ersatzfreiheitsstrafeZulaessig 43 = false ∧
    ersatzfreiheitsstrafeZulaessig 1 = true ∧ ersatzfreiheitsstrafeZulaessig 0 = false := by
  decide

end AustrianLawLean.WrWettG.Spielerschutz
