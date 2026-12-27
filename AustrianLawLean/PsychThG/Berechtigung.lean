import AustrianLawLean.Grundlagen.Wertung

/-!
# Berufsbezeichnung „Psychotherapeut“ und Titelstrafe (§ 8 Abs 1, 4, 6, 7; § 55 Abs 3 bis 5 PThG 2024)

Fassung: RIS, geltende Fassung am 13. Dezember 2026. Bundesgesetz über die Ausübung der
Psychotherapie (Psychotherapiegesetz 2024 – PThG 2024), BGBl. I Nr. 49/2024, zuletzt geändert durch BGBl. I Nr. 50/2025 (die Fassung von § 8 und § 55 hat sich laut RIS-Kopf dadurch
nicht geändert).
Dokumentnummern: § 4 `NOR40261775`, § 8 `NOR40261779`, § 55 `NOR40261826`, § 59 `NOR40261830`, § 63 `NOR40261834`, § 67 `NOR40271125`, § 68 `NOR40261839`.
Vorgängerrecht (nur als Analogie zitiert): § 13 des Psychotherapiegesetzes BGBl. Nr. 361/1990, Fassung vom 9. November 2022, `NOR40161840`.

Zitate (am 20. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 8 Abs 1 PThG 2024:** „Personen, die nach den Bestimmungen dieses Bundesgesetzes zur selbständigen
  Ausübung der Psychotherapie berechtigt sind, haben bei Ausübung des Berufes die Berufsbezeichnung
  1. „Psychotherapeutin“ (weiblich) bzw. 2. „Psychotherapeut“ (männlich) bzw. 3. „Psychotherapeut:in“
  (divers, inter, offen, keine Angabe) zu führen.“
* **§ 8 Abs 4 PThG 2024:** „Berufsangehörige, 1. die die Berufstätigkeit beendet haben oder
  2. deren Berufsberechtigung aufgrund eines zeitweiligen Verzichts der bzw. des Berufsangehörigen ruht
  oder 3. die ihren Beruf im Ausland ausüben, dürfen ihre Berufsbezeichnung samt Zusatzbezeichnung sowie die
  erlernte Methode, sofern kein Bezug zu einer inländischen Berufsausübung gegeben ist, weiterhin mit einem Hinweis auf
  die Nichtausübung des Berufes führen.“ (Vollständig; die Zusatzbezeichnung und die Methode sind nicht modelliert.)
* **§ 8 Abs 6 PThG 2024:** „Die Führung von Berufs-, Zusatz-, Methoden- und Weiterbildungsbezeichnungen
  gemäß Abs. 1 bis 5 ist den dort genannten Personen vorbehalten.“
* **§ 8 Abs 7 PThG 2024:** „Die Führung anderer verwechselbarer Berufs- und Zusatzbezeichnungen durch hierzu nicht
  berechtigte Personen und Bezeichnungen, die geeignet sind, die Berechtigung zur selbständigen Ausübung der Psychotherapie
  oder von Teilen der Psychotherapie vorzutäuschen, sind untersagt.“
* **§ 55 Abs 3 PThG 2024:** „Sofern 1. die Täterin bzw. der Täter bereits zweimal wegen unbefugter berufsmäßiger Ausübung der
  Psychotherapie oder unbefugter Heranziehung zur berufsmäßigen Ausübung der Psychotherapie bestraft worden ist oder 2. die Täterin
  bzw. der Täter bereits zweimal wegen unbefugter Ausübung einer in den §§ 6 und 7 umschriebenen Tätigkeit bestraft worden ist,
  ist sie bzw. er mit einer Geldstrafe bis zu 25 000 Euro zu bestrafen.“
* **§ 55 Abs 4 PThG 2024:** „Wer den 1. in § 8 enthaltenen Bestimmungen des Bezeichnungsrechts,
  […] zuwiderhandelt, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 5 000 Euro
  zu bestrafen.“ (Die Auslassung sind Z 2 bis 4: Meldepflicht des § 17 Abs 5, §§ 40 bis 50 und Verordnungen.)
* **§ 55 Abs 5 PThG 2024:** „Für eine Verwaltungsübertretung gemäß Abs. 1 bis 4 gilt abweichend von
  §§ 10 und 13 Verwaltungsstrafgesetz 1991 (VStG), BGBl. Nr. 52/1991, bei Verhängung einer Geldstrafe
  eine Mindeststrafhöhe von 250 Euro.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Berechtigung zur
selbständigen Ausübung (§§ 10 bis 17 PThG 2024 und folgende) ist nicht modelliert und geht als Tatsache
(Stellung der Person) in das Modell ein.

## Zeitlicher Geltungsbereich (Schlussbestimmungen gelesen)

* **Inkrafttreten:** Das Gesetz tritt mit 1. Jänner 2025 in Kraft, die §§ 9 bis 19 erst mit 1. Oktober 2026 (§ 67 Abs 1 und 2). § 8 und
  § 55 gelten seit 1. Jänner 2025 (RIS: „ab 2025-01-01“).
* **Außerkrafttreten des Vorgängerrechts:** Das Psychotherapiegesetz, BGBl. Nr. 361/1990, das EWR-Psychotherapiegesetz und die
  EWR-Psychotherapieverordnung treten mit Inkrafttreten außer Kraft; die für die Übergangsbestimmungen der §§ 59 bis 65 erforderlichen
  §§ 3 bis 9 des alten Gesetzes bleiben unberührt (§ 68). Das alte § 13 Abs 3 (unten als Analogie) galt damit bis Ablauf des 31. Dezember 2024.
* **Übergang:** Wer am Tag des Inkrafttretens in der Psychotherapeutenliste nach § 17 des alten Gesetzes eingetragen war, gilt als in die
  Berufsliste eingetragen und ist zur selbständigen Ausübung und zur Führung der Berufsbezeichnung berechtigt (§ 59 Abs 1). Wer so berechtigt ist,
  steht im Modell als berechtigt. Die Strafbestimmungen des § 55 gelten nur für Sachverhalte nach dem Inkrafttreten (§ 63 Abs 3).
* **Modellgrenze mit Grund:** Das Modell rechnet das Gesetz für Sachverhalte ab 1. Jänner 2025; ein Bezugstag ist keine Eingabe. Für frühere Sachverhalte
  gilt das Gesetz von 1990, dessen Titelschutz hier nur als Analogie zitiert und nicht modelliert ist (nach § 63 Abs 3 wäre § 55 auf sie ohnehin nicht anzuwenden). Für die Zeit vom
  1. Jänner 2025 bis 30. September 2026, in der die §§ 9 bis 19 noch nicht galten, trägt das Übergangsrecht die Berechtigung; sie ist Tatsache und wird nicht geprüft.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 mit der Normbezeichnung des RIS: `ris.py judikatur "PsychotherapieG 2024 §8"` und
`"PsychotherapieG 2024 §55"` bei Vwgh und bei Justiz, jeweils 0 Treffer (ebenso am 13. Dezember 2026 `"PThG 2024 §8"`).
Zur Vorgängerbestimmung, § 13 Abs 3 des Psychotherapiegesetzes BGBl. Nr. 361/1990 (im RIS in der Fassung vom 9. November 2022
gelesen: „Jede Bezeichnung, die geeignet ist, die Berechtigung zur selbständigen Ausübung der Psychotherapie vorzutäuschen, ist
untersagt.“), gibt es eine Entscheidung des VwGH (`ris.py judikatur "PsychotherapieG §13" --gericht Vwgh`, 2 Treffer):

* **VwGH Ra 2021/11/0091, 9. 11. 2022** (ECLI:AT:VWGH:2022:RA2021110091.L01): »Untersagt ist der Gebrauch von Bezeichnungen, die in ihrer Gesamtheit bei verständiger Würdigung objektiv geeignet sind, die Berechtigung zur selbständigen Ausübung der Psychotherapie iSd. §§ 1 und 2 PsychotherapieG vorzutäuschen.«
* **Derselbe Fall** (ECLI:AT:VWGH:2022:RA2021110091.L02): »weisen für sich genommen eine irreführende Verwechslungsfähigkeit mit der Berufsbezeichnung "Psychotherapeut" nicht auf.«
  Gemeint sind die Bezeichnungen ‚Blitz-Hypnotiseur‘, ‚Mental-Suggesteur‘, ‚Tiefensuggestion‘ und ‚Mental-Suggestion‘; derselbe
  Rechtssatz schließt (ECLI:AT:VWGH:2022:RA2021110091.L02): »Die genannten Bezeichnungen für sich genommen sind somit nicht objektiv geeignet, über das Bestehen einer psychotherapeutischen Berufsberechtigung zu täuschen.«

Die Übertragung auf § 8 Abs 7 PThG 2024 ist eine **Analogie**: Der neue Text hat dasselbe Merkmal („geeignet sind, die
Berechtigung zur selbständigen Ausübung der Psychotherapie“ … „vorzutäuschen“), dazu „oder von Teilen der Psychotherapie“ und als
eigene erste Hälfte die „Führung anderer verwechselbarer Berufs- und Zusatzbezeichnungen durch hierzu nicht berechtigte Personen“,
die § 13 Abs 3 nicht als eigenes Merkmal kannte (der VwGH prüfte die Verwechslungsfähigkeit dort als Teil der Täuschung). Das
Modell nimmt aus der Entscheidung nur, dass die Täuschung eine objektive Wertung über die Bezeichnung in ihrer Gesamtheit ist;
Verwechselbarkeit ist im neuen Text ein eigenes Merkmal (`ohne_taeuschung_entscheidet_verwechslung`). Ob der VwGH zur neuen
Fassung ebenso entscheidet, ist offen.

## Befunde

* **Die Ausnahme des Abs 4 trägt vier Voraussetzungen (`ausnahme_nur_berufsangehoerige`, `inlandsbezug_offen`, `ohne_hinweis_verstoss_pthg`,
  `ohne_fallgruppe_verstoss_pthg`):** Grundlage ist § 8 Abs 6: Die Führung der Berufsbezeichnung nach Abs 1 bis 5 ist „den dort genannten Personen vorbehalten“.
  Abs 4 selbst ist eine Befugnis („dürfen … weiterhin … führen“) mit „sofern kein Bezug zu einer inländischen Berufsausübung gegeben
  ist“ und enthält kein „nur“. Dass die Voraussetzungen zusammen notwendig sind (Berufsangehörige, eine der drei Fallgruppen, der Hinweis,
  kein Inlandsbezug), ergibt sich aus Abs 6 und der Gesamtschau mit Abs 4, nicht aus einem Wort des Abs 4; Hinweis und Inlandsbezug als
  Bedingungen zu lesen ist die Lesart des Modells. Wer nie Berufsangehörige war, entgeht dem Verstoß auch mit Hinweis nicht (ohne verwechselbare oder
  täuschende andere Bezeichnung). Fehlt der Hinweis oder die Fallgruppe, ist der Verstoß gegen Abs 6 gleich, wie der Inlandsbezug ausgeht.
  Der Inlandsbezug ist eine Wertung (Voreinstellung offen); steht der Rest fest, ist das Ergebnis offen, solange der Bezug offen ist.
  Lesart zur Fallgruppe Z 3 (Beruf im Ausland): Das Modell führt die Stellung als Tatsache; wer im Inland weiter berechtigt ist und im Ausland
  arbeitet, hat nach dem Modell keinen Verstoß, weil die Berechtigung den Titel trägt; ob der Text für Z 3 den Hinweis auch dann verlangt, sagt er nicht.
* **Die Stellung ist ein eigener Typ:** Berechtigte sind Berufsangehörige (Berufsangehörige sind nach § 4 Abs 1 Z 1 Psychotherapeutinnen
  und Psychotherapeuten); die Eingabe einer Berechtigten, die nicht Berufsangehörige wäre, gibt es im Modell nicht. Der Typ unterscheidet Personen ohne
  Berufsangehörigkeit, Berufsangehörige ohne Berechtigung (Berufstätigkeit beendet, Berechtigung ruht) und Berechtigte.
* **Feststehend schlägt offen (`kein_titel_ohne_fuehrung`):** Wer die Bezeichnung nicht führt, verstößt nicht gegen
  Abs 6 – gleich, wie die Wertungen ausgehen.
* **Verwechselbarkeit ist ein eigenes Merkmal (`ohne_taeuschung_entscheidet_verwechslung`):** § 8 Abs 7 untersagt zuerst
  die „Führung anderer verwechselbarer Berufs- und Zusatzbezeichnungen durch hierzu nicht berechtigte Personen“, dann täuschende Bezeichnungen.
  Führt eine nicht berechtigte Person nicht die Berufsbezeichnung, aber eine andere Bezeichnung, die nicht täuscht (wie in der
  Entscheidung des VwGH zum alten Recht), hängt das Ergebnis genau an der Wertung zur Verwechselbarkeit (Voreinstellung offen):
  ohne Entscheidung darüber ist es offen, nie „nein“.
* **Täuschung ist eine Wertung, ihre Reichweite eine offene Lesart (`taeuschend_ja_verstoss_pthg`, `taeuschend_offen_offen_pthg`,
  `berechtigte_taeuschung_haengt_an_lesart`):** § 8 Abs 7 verbietet Bezeichnungen, die „geeignet sind“, die Berechtigung
  vorzutäuschen; das Modell führt die Eignung als Wertung. Ob sich „durch hierzu nicht berechtigte Personen“ auch auf die zweite
  Hälfte bezieht, lässt der Satzbau offen. Das Modell führt diese Lesart als Wertung zur Reichweite (Voreinstellung offen):
  Bei nicht berechtigten Personen ergibt eine täuschende andere Bezeichnung den Verstoß, bei berechtigten hängt er an der Lesart.
  In der Sache wird die Täuschung bei einer berechtigten Person selten „ja“ sein (sie täuscht keine Berechtigung vor, die sie hat).
* **Monotonie (`verstoss_monoton_pthg`):** Entscheidet man Inlandsbezug, Verwechselbarkeit, Täuschung oder die Lesart zur Reichweite, verfeinert sich das Ergebnis.
* **Strafrahmen mit Wiederholung (`strafrahmen_ohne_vorstrafen_pthg`, `wiederholung_hebt_obergrenze_an_pthg`):** Der Regelrahmen für
  Verstöße gegen das Bezeichnungsrecht ist 250 bis 5 000 Euro (§ 55 Abs 4 und 5; die Untergrenze gilt nach Abs 5 „bei Verhängung einer
  Geldstrafe“). Wer bereits zweimal wegen unbefugter Ausübung bestraft wurde, ist nach Abs 3 mit bis zu 25 000 Euro zu bestrafen. Abs 3 nennt
  den Bezeichnungsverstoß nach Abs 4 nicht ausdrücklich; ob die Anhebung auch ihn erfasst, ist eine offene Lesart und eine Wertung der Rahmenfunktion. Sie
  prüft nur den Rahmen, nicht einen Verstoß.

## Nicht modelliert

* Die Berechtigung zur selbständigen Ausübung (§§ 10 bis 17 PThG 2024) und die Berufsliste (§§ 23 ff).
* Zusatzbezeichnungen nach Ausrichtung oder Weiterbildung (§ 8 Abs 2 und 3, auch der Vorbehalt für Berechtigte in Abs 6) und die Bezeichnung für
  Fachausbildung unter Lehrsupervision (§ 8 Abs 8).
* Ausbildungsbezeichnungen aus dem EWR (§ 8 Abs 5) und die übrigen Übergangsbestimmungen (§§ 60 bis 63; § 59 Abs 1 geht als Berechtigung ein).
* Die übrigen Tatbestände des § 55 (unbefugte Ausübung, Heranziehung, Meldepflicht beim Ausscheiden aus der Fachausbildung,
  die Abs 4 Z 2 mit „§ 17 Abs. 5“ bezeichnet, obwohl sie in § 17 Abs 4 steht, und Pflichten nach §§ 40 bis 50) und die höheren
  Rahmen des Abs 1 und 2 (bis 15 000, 25 000, 10 000 und 20 000 Euro).
* Versuch (Abs 6) und örtliche Zuständigkeit (Abs 7): nicht modelliert.
* Wann eine Bezeichnung verwechselbar ist (§ 8 Abs 7 erste Hälfte) und wann sie täuscht: Wertungen, nicht geprüft.
* Die Pflicht des Abs 1 (Berechtigte „haben … die Berufsbezeichnung … zu führen“) und Abs 8: nicht modelliert.
* Wer „Berufsangehörige“ ist (Eintragung in die Berufsliste, §§ 22 ff): Tatsache in der Stellung, nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 8 Abs 1, 4, 6, 7, § 55 Abs 3 bis 5 PThG 2024, VwGH Ra 2021/11/0091 (Vorgängerbestimmung, Analogie) | `ausnahme_nur_berufsangehoerige`, `inlandsbezug_offen`, `ohne_hinweis_verstoss_pthg`, `ohne_fallgruppe_verstoss_pthg`, `ohne_taeuschung_entscheidet_verwechslung`, `berechtigte_taeuschung_haengt_an_lesart`, `wiederholung_hebt_obergrenze_an_pthg`, `verstoss_monoton_pthg`

open AustrianLawLean.Grundlagen.Wertung

namespace AustrianLawLean.PsychThG.Berechtigung

/-- Stellung einer Person zum Beruf. Berechtigte sind Berufsangehörige; die Kombination einer Berechtigten, die nicht Berufsangehörige ist,
ist damit nicht ausdrückbar. -/
inductive Stellung where
  /-- Keine Berufsangehörige (nie eingetragen oder nicht Psychotherapeutin bzw. Psychotherapeut). -/
  | nichtBerufsangehoerig
  /-- Berufsangehörige ohne Berechtigung zur selbständigen Ausübung, etwa weil die Berufstätigkeit beendet ist oder die Berechtigung
  wegen eines zeitweiligen Verzichts ruht (§ 8 Abs 4 Z 1 und 2). -/
  | berufsangehoerigOhneBerechtigung
  /-- Berufsangehörige mit Berechtigung zur selbständigen Ausübung der Psychotherapie (§ 8 Abs 1; auch nach § 59 Abs 1). -/
  | berechtigt
  deriving DecidableEq, Repr

/-- Sachverhalt. Tatsachen sind Pflichtfelder, Wertungen haben die Voreinstellung offen.

* Stellung: Berufsangehörigkeit und Berechtigung zur selbständigen Ausübung (§ 8 Abs 1 verweist auf die Berechtigung nach diesem
  Bundesgesetz; die Voraussetzungen sind nicht modelliert). Bei ruhender Berechtigung nach Abs 4 Z 2 gilt die Stellung der Berufsangehörigen ohne Berechtigung.
* Führt die Bezeichnung: führt die Berufsbezeichnung „Psychotherapeut“ (§ 8 Abs 1).
* Fallgruppe nach Abs 4: eine der Fallgruppen Z 1 bis 3 liegt vor (Berufstätigkeit beendet, Berechtigung ruht wegen zeitweiligen
  Verzichts, Beruf im Ausland).
* Hinweis auf die Nichtausübung: die Bezeichnung wird mit einem Hinweis auf die Nichtausübung geführt (Abs 4).
* Inlandsbezug: Wertung, ob ein Bezug zu einer inländischen Berufsausübung gegeben ist (Abs 4: „sofern kein Bezug zu einer
  inländischen Berufsausübung gegeben ist“).
* Führt andere Bezeichnung: führt eine andere Bezeichnung, die auf Psychotherapie hindeutet (§ 8 Abs 7): eine, die nicht in
  Abs 1 bis 5 genannt ist; die Zusatzbezeichnung und Methode, die Abs 2 bis 4 erlauben, zählen nicht dazu (nicht modelliert).
* Verwechselbar: Wertung, ob diese andere Bezeichnung zu den „anderer verwechselbarer Berufs- und Zusatzbezeichnungen“ gehört (§ 8 Abs 7
  erste Hälfte; untersagt nur für nicht Berechtigte).
* Täuschend: Wertung, ob diese andere Bezeichnung geeignet ist, die Berechtigung vorzutäuschen (§ 8 Abs 7 zweite Hälfte;
  nach VwGH Ra 2021/11/0091 zum alten § 13 Abs 3 objektiv, in ihrer Gesamtheit bei verständiger Würdigung; Analogie).
* Reichweite von Abs 7: Wertung der Lesart, ob die zweite Hälfte des § 8 Abs 7 auch berechtigte Personen trifft (ja) oder
  wie die erste nur nicht berechtigte (nein). -/
structure Person where
  stellung : Stellung
  fuehrtBezeichnung : Bool
  fallgruppeAbs4 : Bool
  hinweisNichtausuebung : Bool
  fuehrtAndereBezeichnung : Bool
  inlandsbezug : Wertung := .offen
  verwechselbar : Wertung := .offen
  taeuschend : Wertung := .offen
  abs7AuchBerechtigte : Wertung := .offen

/-- Die Person ist zur selbständigen Ausübung berechtigt. -/
def istBerechtigt (p : Person) : Bool :=
  decide (p.stellung = Stellung.berechtigt)

/-- Die Person ist Berufsangehörige (mit oder ohne Berechtigung). -/
def istBerufsangehoerig (p : Person) : Bool :=
  decide (p.stellung ≠ Stellung.nichtBerufsangehoerig)

/-- Die Ausnahme des § 8 Abs 4: Berufsangehörige einer Fallgruppe mit Hinweis, sofern kein Inlandsbezug besteht. -/
def ausnahmeAbs4 (p : Person) : Wertung :=
  Wertung.und (Wertung.ofBool (istBerufsangehoerig p && p.fallgruppeAbs4 && p.hinweisNichtausuebung))
    (Wertung.nicht p.inlandsbezug)

/-- § 8 Abs 6 in Verbindung mit Abs 1 und Abs 4: die Bezeichnung ist den Berechtigten vorbehalten, außer bei der
Ausnahme des Abs 4. Wer die Bezeichnung nicht führt, verstößt nicht (feststehend vor offen; `kein_titel_ohne_fuehrung`); für Berechtigte zeigen es die Beispiele. -/
def titelVerstoss (p : Person) : Wertung :=
  Wertung.und (Wertung.ofBool (p.fuehrtBezeichnung && !istBerechtigt p)) (Wertung.nicht (ausnahmeAbs4 p))

/-- § 8 Abs 7 erste Hälfte: die Führung anderer verwechselbarer Berufs- und Zusatzbezeichnungen durch hierzu nicht
berechtigte Personen ist untersagt. -/
def verwechslungVerstoss (p : Person) : Wertung :=
  Wertung.und (Wertung.ofBool (p.fuehrtAndereBezeichnung && !istBerechtigt p)) p.verwechselbar

/-- § 8 Abs 7 zweite Hälfte: Bezeichnungen, die geeignet sind, die Berechtigung vorzutäuschen, sind untersagt; für berechtigte
Personen nur nach der Lesart zur Reichweite von Abs 7. -/
def taeuschungVerstoss (p : Person) : Wertung :=
  Wertung.und (Wertung.ofBool p.fuehrtAndereBezeichnung)
    (Wertung.und p.taeuschend (Wertung.oder (Wertung.ofBool (!istBerechtigt p)) p.abs7AuchBerechtigte))

/-- Verstoß gegen das Bezeichnungsrecht (§ 55 Abs 4 Z 1 in Verbindung mit § 8 Abs 4, 6 und 7): „ja“ steht fest, „nein“ ebenso,
„offen“ solange die Wertungen offen sind. -/
def verstoss (p : Person) : Wertung :=
  Wertung.oder (titelVerstoss p) (Wertung.oder (verwechslungVerstoss p) (taeuschungVerstoss p))

/-- § 55 Abs 3 bis 5: Ob der Betrag im Strafrahmen liegt. Regelrahmen für einen Verstoß nach Abs 4 sind 250 bis 5 000 Euro (die Untergrenze
gilt „bei Verhängung einer Geldstrafe“). Hat die Täterin oder der Täter bereits zweimal wegen unbefugter Ausübung bestraft worden (Abs 3),
reicht der Rahmen bis 25 000 Euro; ob das auch für einen Bezeichnungsverstoß gilt, ist die Wertung der Reichweite von Abs 3 (offene Lesart).
Die Funktion sagt nichts darüber, ob ein Verstoß vorliegt. -/
def imStrafrahmenPThG (zweiFruehereStrafen : Bool) (abs3ErfasstTitel : Wertung) (betrag : Nat) : Wertung :=
  if betrag < 250 then Wertung.nein
  else if betrag ≤ 5000 then Wertung.ja
  else if betrag ≤ 25000 then (if zweiFruehereStrafen then abs3ErfasstTitel else Wertung.nein)
  else Wertung.nein

/-- Wer nicht Berufsangehörige ist, kann sich nicht auf Abs 4 berufen: ohne Täuschung und ohne verwechselbare andere
Bezeichnung ist der Verstoß genau das Führen der Bezeichnung (ohne Berechtigung, die es dann nicht gibt), auch mit Hinweis und gleich, wie der Inlandsbezug ausgeht. -/
theorem ausnahme_nur_berufsangehoerige (p : Person) (hb : p.stellung = .nichtBerufsangehoerig)
    (hv : p.verwechselbar = .nein) (ht : p.taeuschend = .nein) :
    verstoss p = Wertung.ofBool p.fuehrtBezeichnung := by
  cases p with
  | mk s f fg hi an il v t l =>
    simp only at hb hv ht
    subst hb hv ht
    cases f <;> cases fg <;> cases hi <;> cases an <;> cases il <;> cases l <;> decide

/-- Der Inlandsbezug ist offen: Steht sonst alles fest (Berufsangehörige ohne Berechtigung, Fallgruppe, Hinweis, keine verwechselbare oder
täuschende andere Bezeichnung), bleibt der Verstoß offen. -/
theorem inlandsbezug_offen (p : Person) (hf : p.fuehrtBezeichnung = true) (hb : p.stellung = .berufsangehoerigOhneBerechtigung)
    (hfg : p.fallgruppeAbs4 = true) (hh : p.hinweisNichtausuebung = true)
    (hi : p.inlandsbezug = .offen) (hv : p.verwechselbar = .nein) (ht : p.taeuschend = .nein) :
    verstoss p = .offen := by
  cases p with
  | mk s f fg hi' an il v t l =>
    simp only at hf hb hfg hh hi hv ht
    subst hf hb hfg hh hi hv ht
    cases an <;> cases l <;> decide

/-- Ohne Hinweis auf die Nichtausübung greift die Ausnahme nicht: Eine Berufsangehörige ohne Berechtigung, die die Bezeichnung führt,
verstößt gleich, wie der Inlandsbezug ausgeht und ob eine Fallgruppe vorliegt. Löscht man die Voraussetzung des Hinweises aus der Ausnahme, scheitert dieser Satz. -/
theorem ohne_hinweis_verstoss_pthg (p : Person) (hf : p.fuehrtBezeichnung = true)
    (hb : p.stellung = .berufsangehoerigOhneBerechtigung) (hh : p.hinweisNichtausuebung = false) :
    verstoss p = .ja := by
  cases p with
  | mk s f fg hi an il v t l =>
    simp only at hf hb hh
    subst hf hb hh
    cases fg <;> cases an <;> cases il <;> cases v <;> cases t <;> cases l <;> decide

/-- Ohne eine der drei Fallgruppen des Abs 4 greift die Ausnahme nicht: Eine Berufsangehörige ohne Berechtigung, die die Bezeichnung
mit Hinweis führt, verstößt gleich, wie der Inlandsbezug ausgeht. Löscht man die Voraussetzung der Fallgruppe aus der Ausnahme, scheitert dieser Satz. -/
theorem ohne_fallgruppe_verstoss_pthg (p : Person) (hf : p.fuehrtBezeichnung = true)
    (hb : p.stellung = .berufsangehoerigOhneBerechtigung) (hfg : p.fallgruppeAbs4 = false) :
    verstoss p = .ja := by
  cases p with
  | mk s f fg hi an il v t l =>
    simp only at hf hb hfg
    subst hf hb hfg
    cases hi <;> cases an <;> cases il <;> cases v <;> cases t <;> cases l <;> decide

/-- Besteht ein Inlandsbezug (ja), greift die Ausnahme nicht: Verstoß. -/
theorem inlandsbezug_ja_titelverstoss (p : Person) (hf : p.fuehrtBezeichnung = true) (hb : istBerechtigt p = false)
    (hi : p.inlandsbezug = .ja) : titelVerstoss p = .ja := by
  cases p with
  | mk s f fg hi' an il v t l =>
    simp only at hf hi
    subst hf hi
    cases s <;> cases fg <;> cases hi' <;> cases an <;> cases v <;> cases t <;> cases l <;>
      first | decide | (exfalso; revert hb; decide)

/-- Feststehend schlägt offen: Wer die Bezeichnung nicht führt, verstößt nicht gegen Abs 6, gleich wie die Wertungen ausgehen. -/
theorem kein_titel_ohne_fuehrung (p : Person) (h : p.fuehrtBezeichnung = false) : titelVerstoss p = .nein := by
  cases p with
  | mk s f fg hi an il v t l =>
    simp only at h
    subst h
    cases s <;> cases fg <;> cases hi <;> cases il <;> cases an <;> cases v <;> cases t <;> cases l <;> decide

/-- Täuschung (ja) durch eine nicht berechtigte Person ergibt den Verstoß (§ 8 Abs 7; entfaltet die Definition, ausgewiesen). -/
theorem taeuschend_ja_verstoss_pthg (p : Person) (he : p.fuehrtAndereBezeichnung = true) (hb : istBerechtigt p = false)
    (h : p.taeuschend = .ja) : verstoss p = .ja := by
  unfold verstoss taeuschungVerstoss
  rw [he, hb, h]
  cases titelVerstoss p <;> cases verwechslungVerstoss p <;> rfl

/-- Lesart zur Reichweite des § 8 Abs 7 zweite Hälfte: Führt eine berechtigte Person eine andere Bezeichnung, die als täuschend
gewertet ist, so ist der Verstoß genau die Lesart zur Reichweite (offen, solange sie offen ist; „ja“ nach der weiten,
„nein“ nach der engen Lesart). -/
theorem berechtigte_taeuschung_haengt_an_lesart (p : Person) (hb : p.stellung = .berechtigt)
    (he : p.fuehrtAndereBezeichnung = true) (h : p.taeuschend = .ja) : verstoss p = p.abs7AuchBerechtigte := by
  cases p with
  | mk s f fg hi an il v t l =>
    simp only at hb he h
    subst hb he h
    cases f <;> cases fg <;> cases hi <;> cases il <;> cases v <;> cases l <;> decide

/-- Bei offener Täuschungswertung einer nicht berechtigten Person, feststehend ohne Titelverstoß und ohne verwechselbare
Bezeichnung, bleibt der Verstoß offen (und wird nicht zu „nein“). Entfaltet die Definition, ausgewiesen. -/
theorem taeuschend_offen_offen_pthg (p : Person) (he : p.fuehrtAndereBezeichnung = true) (hb : istBerechtigt p = false)
    (h : p.taeuschend = .offen) (ht : titelVerstoss p = .nein) (hv : p.verwechselbar = .nein) : verstoss p = .offen := by
  unfold verstoss verwechslungVerstoss taeuschungVerstoss
  rw [he, hb, h, ht, hv]
  rfl

/-- § 8 Abs 7 erste Hälfte neben der zweiten: Führt eine nicht berechtigte Person nicht die Berufsbezeichnung, aber eine
andere Bezeichnung, die nicht täuscht (so wertete VwGH Ra 2021/11/0091 Bezeichnungen wie ‚Blitz-Hypnotiseur‘ zum alten
§ 13 Abs 3; Analogie), dann ist der Verstoß genau die Wertung der Verwechselbarkeit: offen, solange sie offen ist. -/
theorem ohne_taeuschung_entscheidet_verwechslung (p : Person) (hf : p.fuehrtBezeichnung = false)
    (hb : istBerechtigt p = false) (he : p.fuehrtAndereBezeichnung = true) (ht : p.taeuschend = .nein) :
    verstoss p = p.verwechselbar := by
  cases p with
  | mk s f fg hi an il v t l =>
    simp only at hf he ht
    subst hf he ht
    cases s <;> cases fg <;> cases hi <;> cases il <;> cases v <;> cases l <;>
      first | decide | (exfalso; revert hb; decide)

/-- Beispiel zur Entscheidung des VwGH (Analogie): nicht berechtigte Person mit der Bezeichnung ‚Blitz-Hypnotiseur‘, nicht
täuschend; ohne Wertung der Verwechselbarkeit offen, bei der Wertung „nein“ zur Verwechselbarkeit kein Verstoß. Wer die Aussage des
Rechtssatzes zur Verwechslungsfähigkeit überträgt, setzt für solche Bezeichnungen auch die Verwechselbarkeit auf „nein“ (zweiter Teil). -/
example :
    verstoss { stellung := .nichtBerufsangehoerig, fuehrtBezeichnung := false, fallgruppeAbs4 := false,
               hinweisNichtausuebung := false, fuehrtAndereBezeichnung := true, taeuschend := Wertung.nein } = Wertung.offen ∧
    verstoss { stellung := .nichtBerufsangehoerig, fuehrtBezeichnung := false, fallgruppeAbs4 := false,
               hinweisNichtausuebung := false, fuehrtAndereBezeichnung := true, verwechselbar := Wertung.nein,
               taeuschend := Wertung.nein } = Wertung.nein := by
  decide

/-- **Monotonie:** Gleichen sich zwei Sachverhalte in den Tatsachen und entscheidet der zweite Inlandsbezug, Verwechselbarkeit
und Täuschung mindestens so weit wie der erste, so verfeinert sich das Ergebnis. -/
theorem verstoss_monoton_pthg (p q : Person) (h1 : p.stellung = q.stellung)
    (h2 : p.fuehrtBezeichnung = q.fuehrtBezeichnung)
    (h4 : p.fallgruppeAbs4 = q.fallgruppeAbs4) (h5 : p.hinweisNichtausuebung = q.hinweisNichtausuebung)
    (h5' : p.fuehrtAndereBezeichnung = q.fuehrtAndereBezeichnung)
    (h6 : Wertung.Verfeinert p.inlandsbezug q.inlandsbezug) (h6' : Wertung.Verfeinert p.verwechselbar q.verwechselbar)
    (h7 : Wertung.Verfeinert p.taeuschend q.taeuschend)
    (h8 : Wertung.Verfeinert p.abs7AuchBerechtigte q.abs7AuchBerechtigte) :
    Wertung.Verfeinert (verstoss p) (verstoss q) := by
  unfold verstoss titelVerstoss ausnahmeAbs4 verwechslungVerstoss taeuschungVerstoss istBerechtigt istBerufsangehoerig
  rw [h1, h2, h4, h5, h5']
  exact Wertung.oder_mono
    (Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.nicht_mono (Wertung.und_mono (Wertung.verfeinert_refl _)
      (Wertung.nicht_mono h6))))
    (Wertung.oder_mono (Wertung.und_mono (Wertung.verfeinert_refl _) h6')
      (Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono h7
        (Wertung.oder_mono (Wertung.verfeinert_refl _) h8))))

/-- Regelrahmen ohne frühere Strafen: 249 Euro liegen unter, 250 und 5 000 im, 5 001 über dem Rahmen, gleich wie die Lesart zu Abs 3
ausgeht. Reine Auswertung, ausgewiesen (kein Befund über das Gesetz). -/
theorem strafrahmen_ohne_vorstrafen_pthg (l : Wertung) :
    imStrafrahmenPThG false l 249 = .nein ∧ imStrafrahmenPThG false l 250 = .ja ∧
    imStrafrahmenPThG false l 5000 = .ja ∧ imStrafrahmenPThG false l 5001 = .nein := by
  cases l <;> decide

/-- Nach zwei früheren Bestrafungen wegen unbefugter Ausübung (Abs 3) reicht der Rahmen bis 25 000 Euro, aber nur nach der Lesart, dass Abs 3
auch den Bezeichnungsverstoß erfasst: Oberhalb von 5 000 Euro bis 25 000 Euro ist das Ergebnis genau diese Lesart (offen, solange sie
offen ist), darüber „nein“; die Untergrenze von 250 Euro bleibt. -/
theorem wiederholung_hebt_obergrenze_an_pthg (l : Wertung) :
    imStrafrahmenPThG true l 249 = .nein ∧ imStrafrahmenPThG true l 5000 = .ja ∧
    imStrafrahmenPThG true l 5001 = l ∧ imStrafrahmenPThG true l 25000 = l ∧ imStrafrahmenPThG true l 25001 = .nein := by
  cases l <;> decide

/-- Beispiel: Psychotherapeutin ohne Berechtigung führt den Titel, keine Berufsangehörige: Verstoß. -/
example : verstoss { stellung := .nichtBerufsangehoerig, fuehrtBezeichnung := true,
                     fallgruppeAbs4 := false, hinweisNichtausuebung := false, fuehrtAndereBezeichnung := false, inlandsbezug := Wertung.nein, taeuschend := Wertung.nein } = Wertung.ja := by
  decide

/-- Beispiel: Berufsangehörige im Ruhestand mit Hinweis ohne Inlandsbezug (Abs 4): kein Verstoß. -/
example : verstoss { stellung := .berufsangehoerigOhneBerechtigung, fuehrtBezeichnung := true,
                     fallgruppeAbs4 := true, hinweisNichtausuebung := true, fuehrtAndereBezeichnung := false, inlandsbezug := Wertung.nein, taeuschend := Wertung.nein } = Wertung.nein := by
  decide

/-- Beispiel: dieselbe Person, aber nie Berufsangehörige: Verstoß trotz Hinweis. -/
example : verstoss { stellung := .nichtBerufsangehoerig, fuehrtBezeichnung := true,
                     fallgruppeAbs4 := true, hinweisNichtausuebung := true, fuehrtAndereBezeichnung := false, inlandsbezug := Wertung.nein, taeuschend := Wertung.nein } = Wertung.ja := by
  decide

/-- Beispiel: Berufsangehörige mit Hinweis, Inlandsbezug offen: Ergebnis offen. -/
example : verstoss { stellung := .berufsangehoerigOhneBerechtigung, fuehrtBezeichnung := true,
                     fallgruppeAbs4 := true, hinweisNichtausuebung := true, fuehrtAndereBezeichnung := false, taeuschend := Wertung.nein } = Wertung.offen := by
  decide

/-- Beispiel: berechtigte Person ohne täuschende Bezeichnung, kein Verstoß. -/
example : verstoss { stellung := .berechtigt, fuehrtBezeichnung := true,
                     fallgruppeAbs4 := false, hinweisNichtausuebung := false, fuehrtAndereBezeichnung := false, inlandsbezug := Wertung.nein, taeuschend := Wertung.nein } = Wertung.nein := by
  decide

/-- Beispiel: berechtigte Person mit einer anderen, täuschenden Bezeichnung: offen, solange die Lesart zur Reichweite des Abs 7
offen ist; nach der engen Lesart kein Verstoß. -/
example : verstoss { stellung := .berechtigt, fuehrtBezeichnung := true,
                     fallgruppeAbs4 := false, hinweisNichtausuebung := false, fuehrtAndereBezeichnung := true, inlandsbezug := Wertung.nein, taeuschend := Wertung.ja } = Wertung.offen ∧
    verstoss { stellung := .berechtigt, fuehrtBezeichnung := true,
                     fallgruppeAbs4 := false, hinweisNichtausuebung := false, fuehrtAndereBezeichnung := true, inlandsbezug := Wertung.nein, taeuschend := Wertung.ja,
                     abs7AuchBerechtigte := Wertung.nein } = Wertung.nein := by
  decide

/-- Beispiel zur Lesart des Abs 4 Z 3 (Befund): berechtigte Berufsangehörige, die im Ausland arbeitet und die Bezeichnung ohne
Hinweis führt, mit Inlandsbezug: im Modell kein Verstoß, weil die Berechtigung den Titel trägt; wer für Z 3 den Hinweis auch bei
bestehender Berechtigung verlangt, behandelt sie als Berufsangehörige ohne Berechtigung und erhält den Verstoß. -/
example : verstoss { stellung := .berechtigt, fuehrtBezeichnung := true, fallgruppeAbs4 := true,
                     hinweisNichtausuebung := false, fuehrtAndereBezeichnung := false, inlandsbezug := Wertung.ja,
                     taeuschend := Wertung.nein } = Wertung.nein ∧
    verstoss { stellung := .berufsangehoerigOhneBerechtigung, fuehrtBezeichnung := true, fallgruppeAbs4 := true,
               hinweisNichtausuebung := false, fuehrtAndereBezeichnung := false, inlandsbezug := Wertung.ja,
               taeuschend := Wertung.nein } = Wertung.ja := by
  decide

/-- Beispiel: berechtigte Person, keine andere Bezeichnung, Täuschungswertung offen: kein Verstoß. -/
example : verstoss { stellung := .berechtigt, fuehrtBezeichnung := true,
                     fallgruppeAbs4 := false, hinweisNichtausuebung := false, fuehrtAndereBezeichnung := false,
                     inlandsbezug := Wertung.nein } = Wertung.nein := by
  decide

end AustrianLawLean.PsychThG.Berechtigung
