import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.OGAufloesung
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Fristrechnung im Dritten Buch: rückwärts und vorwärts (Hilfsmodul zu §§ 192, 193, 202, 209, 211 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ABGB (Gesetzesnummer `10001622`): § 902. Dieses Modul claimt keine Stelle des UGB; es stellt die
Fristrechnung für Module dieses Gesetzes bereit, die „drei Monate vor“, „neun Monate vor der Anmeldung“ und „in den ersten neun Monaten“ rechnen.

Zitate:
* **§ 902 Abs 1 ABGB:** „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem der Fristenlauf beginnt.“
* **§ 902 Abs 2 ABGB:** „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht, mit dem der Lauf der Frist beginnt, wenn aber dieser Tag in dem letzten Monat fehlt, auf den letzten Tag dieses Monats.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0116194** (`ECLI:AT:OGH0002:2001:RS0116194`, 5 Ob 137/01k, 18. 12. 2001): »Das bedeutet, dass für rückzurechnende materiellrechtliche Fristen des Privatrechts die Zivilkomputationsregeln der §§ 902 bis 904 ABGB gelten.«
  Die Entscheidung rechnet eine Frist von sechs Monaten vom 31. 8. zurück und lässt den 28. 2. als Stichtag genügen; § 902 Abs 2 ABGB gilt also spiegelbildlich
  (fehlt der Tag im Zielmonat, gilt der letzte Tag des Monats). Sie betrifft § 221a AktG, nicht das UGB; für die Fristen dieses Pakets ist das eine
  Übertragung (Lesart, kein Rechtssatz zum UGB).
* **OGH 1 Ob 9/03k** (25. 3. 2003): Der Entscheidungstext nennt die Frage, was bei der Fristrückrechnung gilt, wenn der letzte Tag auf einen Samstag,
  Sonn- oder Feiertag fällt, im bürgerlichen Recht ‚strittig‘ (nur im Entscheidungstext, nicht in einem Rechtssatz). Das Modell hält deshalb beide
  Lesarten offen (siehe `fruehesterTag`).
* **OGH 10 ObS 90/20p** (1. 9. 2020, `JJT_20200901_OGH0002_010OBS00090_20P0000_000`, Rn 17 f, 25): § 903 Satz 3 ABGB normiere »eine Ablaufhemmung für materiell-rechtliche (vorwärtsberechnete) Fristen des Privatrechts«;
  ob bei einer rückgerechneten Frist der vorangehende Werktag gilt (‚spiegelbildlich‘), ließ der OGH offen. Die zwei Lesarten sind daher das rechnerische Ende und der **vorangehende** Werktag, nicht der nächste
  (`Grundlagen.Fristende.Fristfunktion.rueckwaerts`).
* **Vorwärtsfristen mit Handlung** (Einreichung, Aufstellung, Erklärung, Verjährung): § 903 Satz 3 ABGB und Art 5 EuFrÜb rücken ein Fristende an einem freien Tag auf den nächsten Werktag (OGH 1 Ob 55/13i, 7 Ob 157/07z, RS0017550; siehe
  `Grundlagen.Fristende`); das Modell rechnet sie mit `Regel.zivilrecht`, offen bleibt nur der Karfreitag (`rechtzeitigBis`).

Nicht abgefragt: VwGH und VfGH; Rechtsprechung zu den Fristen der §§ 192, 202 UGB selbst (nicht gefunden, nicht nach Volltext gesucht).

## Spannungen

* **Rückgerechnete Fristen im Privatrecht (`fruehesterTag`):** § 902 Abs 2 ABGB sagt nichts zur Rückrechnung; RS0116194 wendet ihn spiegelbildlich an,
  und ob ein Fristende auf einem Samstag, Sonntag oder Feiertag zurückberechnet wird, nennt 1 Ob 9/03k strittig; 10 ObS 90/20p ließ offen, ob § 903 Satz 3 ‚spiegelbildlich‘ gilt (der vorangehende Werktag).
  Das Modell rechnet beide Lesarten (`Ende.offen`): das rechnerische Ende und den vorangehenden Werktag; dazwischen ist das Ergebnis `offen`. Der nächste Werktag ist keine Lesart.

## Befunde

* **Eine Rückrechnung für alle Module (`rueckrechnung_klemmgrenze`, `spaetesterTag_wie_og`):** Die Rückrechnung ist die von `OGAufloesung` (§ 132 Abs 1), auf beliebige Monatszahlen verallgemeinert: Ein Tag liegt „mindestens“ (oder „höchstens“) `n` Monate vor dem Ereignis, wenn die vorwärts gerechnete Frist (Klemmregel des § 902 Abs 2 ABGB) nicht nach (oder nicht vor) dem Ereignis endet.
  Für sechs Monate vor dem 28. 2. 2026 ist der späteste Tag der 31. 8. 2025 (wie in `OGAufloesung`), der früheste der 28. 8. 2025; die Tage dazwischen erfüllen beides. Nach der spiegelbildlichen Rechnung der Rechtsprechung (siehe oben) wäre der späteste Tag der 28. 8. 2025 (`monateFrueher`); `OGAufloesung` nimmt die Vorwärtsrechnung (31. 8.), `OGAufloesung` ist Paket 2 und hier nicht geändert.
* **Rückwärts: rechnerisch oder vorangehender Werktag (`fruehesterTag_samstag`, `nichtFrueherAls_beidseitig`):** Art 5 EuFrÜb gilt rückwärts nicht (Art 1 Abs 1 letzter Satz); fällt der gerechnete Tag auf einen Sonntag oder Feiertag, ist offen, ob der Tag selbst
  oder der vorangehende Werktag gilt (nur ein Sonntag oder Feiertag, der Samstag bleibt: beide Lesarten stimmen dort überein). Der nächste Werktag ist keine Lesart (`Fristfunktion.rueckwaerts`).
* **Vorwärts mit Handlung (`rechtzeitigBis_beispiel`):** Endet eine Frist (Handlung vor Ablauf) auf einem Samstag, Sonntag oder Feiertag, rückt das Ende auf den nächsten Werktag (OGH 1 Ob 55/13i, 7 Ob 157/07z; `Regel.zivilrecht`, Art 5 EuFrÜb);
  offen bleibt nur ein Ende am Karfreitag (`rechtzeitigBis_karfreitag`). Der Wortlaut des § 903 Satz 3 allein (nur Sonntag und Feiertag) ist eine Vergleichsrechnung (`Regel.abgb903`), keine Lesart des Modells.

**Annahmen:** Zeiten sind ganze Tage; die Feiertage kommen vom Kalender `Fristende.argKalender` mit offener Notifikation des Karfreitags.
Das Ereignis, von dem zurückgerechnet wird, gilt als Tag der Eintragung, Anmeldung oder des Geschäftsjahresschlusses selbst; ob der Ereignistag bei der
Rückrechnung mitzählt, sagt die Rechtsprechung nicht (die Rückrechnung zählt den Tag mit dem entsprechenden Monatstag als noch zulässig, wie in RS0116194).
Dass die Rückblickfenster der Module (zum Beispiel ‚innerhalb von 24 Monaten vor‘, ‚höchstens neun Monate vor‘, ‚letzten drei Monate vor‘) zurückberechnete Fristen mit möglichem vorangehendem Werktag sind, ist eine Annahme: 10 ObS 90/20p betraf eine
Erklärungsfrist (§ 5a Abs 2 KBGG), keine Frist des Rechnungslegungsrechts. Ebenso ist die Behandlung von Aufstellung, Einreichung und Offenlegung als Handlungsfristen mit der Voreinstellung des Zivilrechts (`rechtzeitigBis`) eine Analogie
zur privatrechtlichen Verjährungs- und Erklärungsfrist, kein Rechtssatz zum UGB.

## Nicht modelliert

* Fristen in Wochen und Tagen, rückgerechnet; Fristen nach Stunden; die Frage, ob die Frist verfahrens- oder materiellrechtlich ist
  (hier: materiellrechtliche Fristen des Unternehmensrechts); Feiertage außerhalb Österreichs und regionale Feiertage.

## Mutationstest

`monateAbBeginn` hat keinen gültigen automatischen Mutanten; Handmutanten (`vortag` weggelassen, Monate um 1 verschoben) brechen `monateAbBeginn_beispiel` und `monateAbBeginn_schaltjahr`. Geprüft am 18. Dezember 2026 mit `tools/mutiere.py` (nach der Umstellung auf `Fristfunktion`): 70 Mutanten, 60 gültig, 46 getötet, 14 überlebt, 10 ungültig. Die zwei Mutanten, die die Notifikation des Karfreitags (`argKalender .offen`) auf `.ja` setzen (`fruehesterTag`, `rechtzeitigBisZwischen`), überleben und sind gleichwertig: `fruehesterTag` rechnet über `vorangehenderWerktag`, der den Karfreitag nicht als freien Tag kennt, und `rechtzeitigBisZwischen` benutzt vom späten Rand nur das späte Ende (`spaet`), und das ist mit offener und mit bejahter Notifikation gleich (Karfreitag 3. 4. 2026: beide 7. 4. 2026); `rechtzeitigBis_karfreitag` hält den Fall fest. Die zwölf Mutanten der Zahlen in `spaetesterTag` und `fruehesterTagRechnerisch` ändern nur die Suchgrenzen (Brennstoff und Startpunkt der Suche), nicht die Rechtsaussage; sie sind gleichwertig, solange die Grenzen reichen (`rueckrechnung_fuenf_jahre` für 60 Monate). `spaetesterTag_wie_og_suche` zeigt die Gleichheit mit `OGAufloesung` für beliebige Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Hilfsmodul: zurückgerechnete und vorwärts gerechnete Fristen der Rechnungslegung (zwei Lesarten, § 902 ABGB) | `rueckrechnung_klemmgrenze`, `fruehesterTag_samstag`, `nichtFrueherAls_beidseitig`, `nichtFrueherAls_werktag`, `monateAbBeginn_beispiel`, `rechtzeitigBis_beispiel`

namespace AustrianLawLean.UGB.RechnungslegungFristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende argKalender vorangehenderWerktag)

/-! ## Rückwärts gerechnete Fristen -/

open AustrianLawLean.UGB.OGAufloesung (spaetesterKuendigungstagSuche spaetesterKuendigungstag)

/-- Der späteste Tag `k`, dessen Frist von `monate` Monaten (vorwärts mit der Klemmregel des § 902 Abs 2 ABGB, `Datum.plusMonate`) nicht nach dem Ereignis `e` endet, von hinten gesucht.
    Das ist die Rückrechnung von `OGAufloesung` (§ 132 Abs 1: „mindestens sechs Monate vor“), auf beliebige Monatszahlen verallgemeinert. -/
def spaetesterTagSuche (monate : Nat) : Nat → Datum → Nat → Nat
  | 0, _, t => t
  | n + 1, e, t => if Datum.le (Datum.plusMonate (Datum.ofTag t) monate) e then t else spaetesterTagSuche monate n e (t - 1)

/-- Der späteste Tag, der mindestens `monate` Monate vor dem Ereignis `e` liegt (als Tageszahl). Dies ist die Brücke zu `OGAufloesung` (`spaetesterTag_wie_og`); die Aufrufer in diesem Paket verwenden
    `fruehesterTag`, `nichtFrueherAls` und `rechtzeitigBis(Zwischen)`, nicht diese Funktion. Sie steht hier, damit die Gleichheit mit der Regel des Pakets 2 bewiesen ist (Paket 2 bleibt unverändert). -/
def spaetesterTag (e : Datum) (monate : Nat) : Nat := spaetesterTagSuche monate (31 * monate + 62) e e.toTag

/-- Derselbe Satz wie in `OGAufloesung`, für sechs Monate: Die Rückrechnung ist dieselbe Regel (gleiche Klemmgrenze). -/
theorem spaetesterTag_wie_og_suche (n : Nat) (e : Datum) (t : Nat) :
    spaetesterTagSuche 6 n e t = spaetesterKuendigungstagSuche n e t := by
  induction n generalizing t with
  | zero => rfl
  | succ n ih => simp only [spaetesterTagSuche, spaetesterKuendigungstagSuche, ih]

/-- Der früheste Tag `s`, dessen Frist von `monate` Monaten (vorwärts, Klemmregel) nicht vor dem Ereignis `e` endet: „höchstens `monate` Monate vor dem Ereignis“. Von unten gesucht. -/
def fruehesterTagSuche (monate : Nat) : Nat → Datum → Nat → Nat
  | 0, _, t => t
  | n + 1, e, t => if Datum.le e (Datum.plusMonate (Datum.ofTag t) monate) then t else fruehesterTagSuche monate n e (t + 1)

/-- Der früheste Tag, der höchstens `monate` Monate vor dem Ereignis `e` liegt (rechnerisch, als Tageszahl). -/
def fruehesterTagRechnerisch (e : Datum) (monate : Nat) : Nat := fruehesterTagSuche monate (31 * monate + 62) e (e.toTag - (31 * monate + 31))

/-- Das Datum `n` Monate vor `d`: der Tag mit derselben Zahl; fehlt er im Zielmonat, der letzte Tag dieses Monats. Das ist § 902 Abs 2 ABGB spiegelbildlich, wie es
    RS0116194 anwendet (31. 8. minus sechs Monate ist der 28. 2.). Das ist die zweite Lesart des Rückrechnens an der Klemmgrenze (siehe `fruehesterTag`). -/
def monateFrueher (d : Datum) (n : Nat) : Datum :=
  monateZurueck d n

/-- Der früheste Tag, der bei einer um `monate` zurückgerechneten Frist („höchstens `monate` Monate vor dem Ereignis“) noch zählt, mit zwei Unsicherheiten:
    (1) an der Klemmgrenze die frühere Lesart der spiegelbildlichen Rechnung nach RS0116194 (`monateFrueher`: 31. 8. minus sechs Monate ist der 28. 2.) gegen die Vorwärtsrechnung von `OGAufloesung`
    (28. 2. plus sechs Monate endet am 28. 8., also erst der 1. 3.); (2) ein freier Tag am Rand: Art 5 EuFrÜb gilt für zurückberechnete Fristen nicht (Art 1 Abs 1 letzter Satz), und ob der vorangehende
    Werktag gilt, ließ 10 ObS 90/20p offen (strittig nach 1 Ob 9/03k). Der spätere Rand ist der gerechnete Tag der Vorwärtsrechnung, der frühere der **vorangehende Werktag** des kleineren gerechneten Tages
    (`Fristfunktion.rueckwaerts`); der nächste Werktag ist keine Lesart. Fällt alles zusammen: `Ende.am`. -/
def fruehesterTag (ereignis : Datum) (monate : Nat) : Ende :=
  let a := fruehesterTagRechnerisch ereignis monate
  Ende.aus (vorangehenderWerktag (argKalender .offen) (min a (monateFrueher ereignis monate).toTag)) a

/-- Ob `tag` nicht früher liegt als das Ende der Rückrechnung `e`: `ja` ab dem späteren, `nein` vor dem früheren möglichen Tag, dazwischen `offen`. -/
def nichtFrueherAls (e : Ende) (tag : Datum) : Wertung :=
  if e.spaet ≤ tag.toTag then .ja
  else if tag.toTag < e.frueh then .nein
  else .offen

/-! ## Vorwärts gerechnete Fristen -/

/-- Das rechnerische Ende einer Frist von `n` Monaten ab dem Beginn des Geschäftsjahrs (der Beginntag zählt mit): der Tag vor dem Tag, der dem Beginn im
    `n`-ten Monat danach entspricht (Beispiele in `monateAbBeginn_beispiel`). -/
def monateAbBeginn (beginn : Datum) (n : Nat) : Datum := (beginn.plusMonate n).vortag

/-- Ob eine Handlung am Tag `tag` vor Ablauf einer Frist rechtzeitig ist, wenn das rechnerische Ende zwischen `frueh` und `spaet` liegt (zwei Lesarten der Monatsrechnung): Ein Ende auf einem freien Tag rückt nach der
    Voreinstellung des Zivilrechts (`Fristfunktion.zivilrecht`: § 903 Satz 3 ABGB und Art 5 EuFrÜb, OGH 1 Ob 55/13i, 7 Ob 157/07z). `ja` bis zum verschobenen früheren Ende, `nein` nach dem verschobenen späteren, dazwischen `offen`. -/
def rechtzeitigBisZwischen (frueh spaet tag : Datum) : Wertung :=
  let a := Fristfunktion.zivilrecht.ende (argKalender .offen) frueh.toTag
  let b := Fristfunktion.zivilrecht.ende (argKalender .offen) spaet.toTag
  (Ende.aus a.frueh b.spaet).rechtzeitig tag.toTag

/-- Ob eine Handlung am Tag `tag` vor Ablauf einer Frist mit rechnerischem Ende `rechnerisch` rechtzeitig ist: `ja` bis zum nach Art 5 EuFrÜb und § 903 Satz 3 ABGB verschobenen Ende (Voreinstellung des Zivilrechts,
    `Fristfunktion.zivilrecht`), `nein` danach; `offen` nur, wenn das Ende auf einen Karfreitag fällt (Notifikation offen). -/
def rechtzeitigBis (rechnerisch tag : Datum) : Wertung := rechtzeitigBisZwischen rechnerisch rechnerisch tag

/-! ## Sätze und Beispiele -/

/-- Die Klemmgrenze, von beiden Seiten aus derselben Regel: Ereignis 28. 2. 2026, sechs Monate. Der späteste Tag, der „mindestens sechs Monate davor“ liegt, ist der 31. 8. 2025 (sein Ende klemmt auf den 28. 2.);
    der früheste Tag, der „höchstens sechs Monate davor“ liegt, ist der 28. 8. 2025. Für das Ereignis 31. 8. 2026 ist der späteste Tag der 28. 2. 2026 (wie in der Rechtsprechung), der früheste nach der Vorwärtsrechnung der 1. 3. 2026 (die spiegelbildliche Lesart der Rechtsprechung hat den 28. 2.; `fruehesterTag` hält beides offen). Der 28. bis 31. 8. 2025 erfüllt beides, weil die Frist an der Klemmgrenze genau sechs Monate beträgt;
    der 27. 8. nicht „höchstens“, der 1. 9. nicht „mindestens“. Dieselbe Zahl wie in `OGAufloesung` (31. 8. 2025). Im Schaltjahr: Ereignis 29. 2. 2028 gibt den 29. 8. 2027. -/
theorem rueckrechnung_klemmgrenze :
    spaetesterTag ⟨2026, 2, 28⟩ 6 = Datum.toTag ⟨2025, 8, 31⟩ ∧ fruehesterTagRechnerisch ⟨2026, 2, 28⟩ 6 = Datum.toTag ⟨2025, 8, 28⟩ ∧
    spaetesterTag ⟨2026, 2, 28⟩ 6 = OGAufloesung.spaetesterKuendigungstag ⟨2026, 2, 28⟩ ∧
    spaetesterTag ⟨2026, 8, 31⟩ 6 = Datum.toTag ⟨2026, 2, 28⟩ ∧ fruehesterTagRechnerisch ⟨2026, 8, 31⟩ 6 = Datum.toTag ⟨2026, 3, 1⟩ ∧
    monateFrueher ⟨2026, 8, 31⟩ 6 = ⟨2026, 2, 28⟩ ∧ monateFrueher ⟨2028, 8, 31⟩ 6 = ⟨2028, 2, 29⟩ ∧
    fruehesterTagRechnerisch ⟨2028, 2, 29⟩ 6 = Datum.toTag ⟨2027, 8, 29⟩ ∧ fruehesterTagRechnerisch ⟨2027, 1, 15⟩ 2 = Datum.toTag ⟨2026, 11, 15⟩ := by
  decide +kernel

/-- Derselbe Tageszähler wie in `OGAufloesung` für sechs Monate, auf einigen Beispielen (der allgemeine Satz ist `spaetesterTag_wie_og_suche`). -/
theorem spaetesterTag_wie_og :
    spaetesterTag ⟨2026, 12, 31⟩ 6 = OGAufloesung.spaetesterKuendigungstag ⟨2026, 12, 31⟩ ∧ spaetesterTag ⟨2027, 2, 28⟩ 6 = OGAufloesung.spaetesterKuendigungstag ⟨2027, 2, 28⟩ := by
  decide +kernel

/-- Der gerechnete Tag 30. 9. 2026 (Mittwoch) ist ein Werktag, die Lesarten stimmen überein. Der 27. 9. 2026 (Sonntag, aus 27. 12. 2026) ist offen zwischen dem vorangehenden Werktag,
    Samstag, 26. 9. 2026 (der Samstag zählt rückwärts als Werktag, `Grundlagen.Fristende` Annahme 8), und dem Sonntag selbst; der 26. 9. 2026 (Samstag, aus 26. 12. 2026) bleibt der Samstag (beide Lesarten stimmen überein, `Ende.am`).
    Der nächste Werktag (Montag, 28. 9.) ist keine Lesart. -/
theorem fruehesterTag_samstag :
    (fruehesterTag ⟨2026, 12, 30⟩ 3 = .am (Datum.toTag ⟨2026, 9, 30⟩)) ∧
    (fruehesterTag ⟨2026, 12, 27⟩ 3 = .offen (Datum.toTag ⟨2026, 9, 26⟩) (Datum.toTag ⟨2026, 9, 27⟩)) ∧
    (fruehesterTag ⟨2026, 12, 26⟩ 3 = .am (Datum.toTag ⟨2026, 9, 26⟩)) := by decide +kernel

/-- Beidseitig an der Grenze (Ereignis Sonntag, 27. 12. 2026; der gerechnete Tag ist der Sonntag, 27. 9.): Vor dem vorangehenden Werktag (Samstag, 26. 9.) `nein`, am Samstag `offen`, am gerechneten Tag
    selbst `ja`; der Montag, 28. 9., ist wie jeder spätere Tag `ja`. -/
theorem nichtFrueherAls_beidseitig :
    let e := fruehesterTag ⟨2026, 12, 27⟩ 3
    nichtFrueherAls e ⟨2026, 9, 25⟩ = .nein ∧ nichtFrueherAls e ⟨2026, 9, 26⟩ = .offen ∧
    nichtFrueherAls e ⟨2026, 9, 27⟩ = .ja ∧ nichtFrueherAls e ⟨2026, 9, 28⟩ = .ja := by
  decide +kernel

/-- Ereignis 31. 12. 2027 (Freitag), höchstens drei Monate davor: Die Vorwärtsrechnung ergibt Freitag, den 1. 10. 2027 (30. 9. plus drei Monate endet am 30. 12.), die spiegelbildliche Rechnung den 30. 9. 2027;
    davor `nein`, am 30. 9. `offen`, ab dem 1. 10. `ja`. -/
theorem nichtFrueherAls_werktag :
    let e := fruehesterTag ⟨2027, 12, 31⟩ 3
    nichtFrueherAls e ⟨2027, 9, 29⟩ = .nein ∧ nichtFrueherAls e ⟨2027, 9, 30⟩ = .offen ∧ nichtFrueherAls e ⟨2027, 10, 1⟩ = .ja := by
  decide +kernel

/-- Beispiel für das Fristende nach Monaten ab Beginn des Geschäftsjahrs: Beginn 1. 1. 2027, neun Monate: bis 30. 9. 2027; Beginn 1. 7., neun Monate: bis 31. 3. des Folgejahres. -/
theorem monateAbBeginn_beispiel :
    monateAbBeginn ⟨2027, 1, 1⟩ 9 = ⟨2027, 9, 30⟩ ∧ monateAbBeginn ⟨2026, 7, 1⟩ 9 = ⟨2027, 3, 31⟩ := by decide

/-- Rechtzeitigkeit vor Ablauf: Das rechnerische Ende 30. 9. 2028 ist ein Samstag und rückt nach Art 5 EuFrÜb auf Montag, 2. 10. Am 30. 9. und am Montag 2. 10. `ja`, am Dienstag 3. 10. `nein`;
    ein Ende an einem Werktag (Donnerstag, 30. 9. 2027) rückt nicht: Am Freitag, 1. 10. 2027, `nein`. Ein Ende am Sonntag (31. 12. 2028) rückt auf Montag, 1. 1. 2029 (Feiertag) und weiter auf Dienstag, 2. 1. 2029. -/
theorem rechtzeitigBis_beispiel :
    rechtzeitigBis ⟨2028, 9, 30⟩ ⟨2028, 9, 30⟩ = .ja ∧ rechtzeitigBis ⟨2028, 9, 30⟩ ⟨2028, 10, 2⟩ = .ja ∧
    rechtzeitigBis ⟨2028, 9, 30⟩ ⟨2028, 10, 3⟩ = .nein ∧ rechtzeitigBis ⟨2027, 9, 30⟩ ⟨2027, 10, 1⟩ = .nein ∧
    rechtzeitigBis ⟨2028, 12, 31⟩ ⟨2029, 1, 2⟩ = .ja ∧ rechtzeitigBis ⟨2028, 12, 31⟩ ⟨2029, 1, 3⟩ = .nein := by
  decide +kernel

/-- Jahresfristen ab Beginn mit Schaltjahr: 1. 3. 2027 plus zwölf Monate endet am 29. 2. 2028; 1. 3. 2028 am 28. 2. 2029; der 31. 1. plus ein Monat endet am 28. 2. (klemmt). -/
theorem monateAbBeginn_schaltjahr :
    monateAbBeginn ⟨2027, 3, 1⟩ 12 = ⟨2028, 2, 29⟩ ∧ monateAbBeginn ⟨2028, 3, 1⟩ 12 = ⟨2029, 2, 28⟩ ∧ monateAbBeginn ⟨2027, 1, 31⟩ 1 = ⟨2027, 2, 27⟩ := by decide

/-- Karfreitag 3. 4. 2026 als rechnerisches Ende (Art 5 EuFrÜb): ob er ein freier Tag ist, ist offen (Notifikation); daher am Karfreitag `ja`, am Dienstag 7. 4. (Ostermontag dazwischen) `offen`, am Mittwoch 8. 4. `nein`. Das ist der einzige `offen`-Fall der Vorwärtsrechnung. -/
theorem rechtzeitigBis_karfreitag :
    rechtzeitigBis ⟨2026, 4, 3⟩ ⟨2026, 4, 3⟩ = .ja ∧ rechtzeitigBis ⟨2026, 4, 3⟩ ⟨2026, 4, 7⟩ = .offen ∧ rechtzeitigBis ⟨2026, 4, 3⟩ ⟨2026, 4, 8⟩ = .nein := by decide +kernel

/-- Fünf Jahre (60 Monate) zurück: Ereignis 28. 2. 2030: der späteste Tag ist der 28. 2. 2025 (der 1. 3. 2025 endet erst am 1. 3. 2030); der früheste „höchstens fünf Jahre“ ebenfalls der 28. 2. 2025
    (1. 3. 2024 plus 60 Monate endet am 1. 3. 2029, der 28. 2. 2025 am 28. 2. 2030). Die Suchgrenzen reichen also auch für lange Fristen. -/
theorem rueckrechnung_fuenf_jahre :
    spaetesterTag ⟨2030, 2, 28⟩ 60 = Datum.toTag ⟨2025, 2, 28⟩ ∧ fruehesterTagRechnerisch ⟨2030, 2, 28⟩ 60 = Datum.toTag ⟨2025, 2, 28⟩ := by decide +kernel

end AustrianLawLean.UGB.RechnungslegungFristen
