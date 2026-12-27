import AustrianLawLean.UrlG.Anspruch

/-!
# Ersatzleistung für Urlaub bei Beendigung des Arbeitsverhältnisses (§ 10 UrlG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Urlaubsgesetz (UrlG) § 10 (`NOR40247600`, in Kraft ab
1. November 2022). Zum Vergleich die frühere Fassung (`NOR40031557`, bis 31. Oktober 2022). CC BY 4.0.

Zitate:
* **§ 10 Abs 1 UrlG:** „Dem Arbeitnehmer gebührt für das Urlaubsjahr, in dem das Arbeitsverhältnis
  endet, zum Zeitpunkt der Beendigung des Arbeitsverhältnisses eine Ersatzleistung als Abgeltung für den
  der Dauer der Dienstzeit in diesem Urlaubsjahr im Verhältnis zum gesamten Urlaubsjahr entsprechenden
  Urlaub. Bereits verbrauchter Jahresurlaub ist auf das aliquote Urlaubsausmaß anzurechnen. Urlaubsentgelt
  für einen über das aliquote Ausmaß hinaus verbrauchten Jahresurlaub ist nicht rückzuerstatten, außer bei
  Beendigung des Arbeitsverhältnisses durch 1. unberechtigten vorzeitigen Austritt oder 2. verschuldete
  Entlassung. Der Erstattungsbetrag hat dem für den zu viel verbrauchten Urlaub zum Zeitpunkt des
  Urlaubsverbrauchs erhaltenen Urlaubsentgelt zu entsprechen.“
* **§ 10 Abs 2 UrlG (geltende Fassung):** „Abweichend von Abs. 1 gebührt im Fall eines unberechtigten
  vorzeitigen Austritts keine Ersatzleistung für die fünfte und sechste Woche des Anspruchs auf Urlaub aus
  dem laufenden Urlaubsjahr.“
* **§ 10 Abs 2 UrlG (bis 31. Oktober 2022, historisch):** „Eine Ersatzleistung gebührt nicht, wenn der
  Arbeitnehmer ohne wichtigen Grund vorzeitig austritt.“
* **§ 10 Abs 3 UrlG:** „Für nicht verbrauchten Urlaub aus vorangegangenen Urlaubsjahren gebührt anstelle
  des noch ausständigen Urlaubsentgelts eine Ersatzleistung in vollem Ausmaß des noch ausständigen
  Urlaubsentgelts, soweit der Urlaubsanspruch noch nicht verjährt ist.“
* **§ 10 Abs 5 UrlG:** „Die Ersatzleistung im Sinne der Abs. 1, 3 und 4 gebührt den Erben, wenn das
  Arbeitsverhältnis durch Tod des Arbeitnehmers endet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: OGH zu § 10 UrlG (38 Treffer am 4. 12. 2026).
* **OGH RS0133974** (`ECLI:AT:OGH0002:2022:RS0133974`, 8ObA95/21k, 8ObA99/21y, 8ObA37/22g, 8ObA31/22z): Art 7 Abs 2 der Richtlinie 2003/88/EG räume einen Mindesturlaubsanspruch von nur vier Wochen ein; »Um den
  unionsrechtlichen Vorgaben des EuGH (C‑233/20) […] gerecht zu werden und dafür Sorge zu tragen, dass die
  Klägerin für den zum Zeitpunkt der Beendigung des Arbeitsverhältnisses offenen Resturlaub eine finanzielle
  Vergütung erhält, genügt es nach dem Grundsatz des Vorrangs des Unionsrechts, § 10 Abs 2 UrlG (nur)
  insoweit unangewendet zu lassen, als die Klägerin eine Urlaubsersatzleistung auf Grundlage des
  unionsrechtlich garantierten Mindesturlaubs von vier Wochen erhält.« **Schluss, nicht Wortlaut:** Die
  Entscheidungen stammen aus dem Jahr 2022 und betreffen die damals noch geltende Fassung des Abs 2
  (kein Ersatz bei Austritt ohne wichtigen Grund); die geltende Fassung nimmt nur die fünfte und sechste
  Woche aus, und das passt zu den vier Wochen des Unionsrechts.
* **OGH 8 ObA 23/23z (27. 6. 2023, Entscheidungstext, Rz 6, 10, 15; RS0134421):** Rz 10: „Bei Beendigung
  des Arbeitsverhältnisses gebührt dem Arbeitnehmer nach § 10 Abs 3 UrlG für den nicht verbrauchten Urlaub aus
  vorangegangenen Urlaubsjahren eine Ersatzleistung in der Höhe des noch ausständigen Urlaubsentgelts, soweit
  der Urlaubsanspruch noch nicht verjährt ist.“ Rz 15: Die Erstbeklagte habe den Kläger weder zum Verbrauch
  aufgefordert noch auf die drohende Verjährung hingewiesen und damit gegen ihre vom EuGH festgelegte
  Verpflichtung verstoßen, „was einer Verjährung des Urlaubsanspruchs nach Art 7 Abs 1 der
  Arbeitszeit-Richtlinie 2003/88/EG entgegensteht“; der Revision der Arbeitgeberin wurde nicht Folge gegeben
  (nach der Wiedergabe in Rz 6 hatte das Berufungsgericht dem Arbeitnehmer wegen des Anwendungsvorrangs des
  Unionsrechts eine Entschädigung für 180 nicht verbrauchte Urlaubstage zugesprochen; der über den Jahresurlaub
  von vier Wochen hinausgehende Anspruch sei verjährt). Das
  ist der Fall dieses Dateikopfs: Ersatzleistung für alten, nach § 4 Abs 5 UrlG verjährten, unionsrechtlich
  aber gesicherten Rest ohne Hinweis des Arbeitgebers. Das Modell zählt ihn daher mit
  (`vorjahreWerktageUnion`); die Höhe des gesicherten Teils (höchstens vier Wochen je Urlaubsjahr) bleibt
  Parameter.
* **OGH RS0077943** (`ECLI:AT:OGH0002:1995:RS0077943`): »Ansprüche auf Urlaubsentschädigung verjähren nicht
  im Sinne des § 4 Abs 5 UrlG in zwei Jahren, sondern gemäß § 1486 Z 5 ABGB in drei Jahren ab Fälligkeit
  (= Ende des Arbeitsverhältnisses).« (Nicht modelliert.)
* **OGH RS0058728** (`ECLI:AT:OGH0002:1988:RS0058728`): Ausfallprinzip auch für § 10 (siehe
  `UrlG.Urlaubsentgelt`).

## Befunde

* **Austritt ohne wichtigen Grund (`austritt_neu_nie_weniger_als_alt`, `austritt_neu_gegenueber_alt`):** Nach
  der geltenden Fassung gibt es auch beim unberechtigten Austritt eine Ersatzleistung für die ersten vier
  Wochen des laufenden Urlaubsjahres; nach dem **Wortlaut** der früheren Fassung gab es nichts. Nach
  RS0133974 (oben; sie betrifft die alte Fassung) war § 10 Abs 2 UrlG alt für den unionsrechtlichen
  Mindesturlaub von vier Wochen schon vorher unanwendbar; der Unterschied zwischen alt und neu gilt
  daher nur für den Wortlaut, nicht für die Rechtslage (`ersatzZaehlerAlt` modelliert den Wortlaut). Die
  neue Fassung ist nie schlechter für den Arbeitnehmer, und bei Ausmaß 30 und halbem Urlaubsjahr gibt es
  12 statt 0 Werktage.
* **Austritt nie besser als sonst (`austritt_nie_mehr`):** Beim unberechtigten Austritt gebührt nie mehr
  als bei jeder anderen Beendigung.
* **Ersatzleistung oder Rückzahlung, nie beides (`nie_beides`):** Wer Ersatzleistung für das laufende Jahr
  bekommt, muss nichts zurückzahlen (und umgekehrt).
* **Nur zwei Beendigungsarten zahlen zurück (`rueckzahlung_nur_bei_austritt_und_entlassung`).**
* **Obergrenze (`ersatz_hoechstens_aliquot`):** Die Ersatzleistung für das laufende Jahr übersteigt nie das
  aliquote Ausmaß.
* **Tod (`erben_nur_bei_tod`):** Die Ersatzleistung gebührt den Erben nur bei Beendigung durch Tod.

**Annahmen:** (1) Aliquotierung nach Tagen: Dienstzeit im Urlaubsjahr in Tagen im Verhältnis zu den Tagen
des Urlaubsjahres; die Rechnung bleibt als Bruch (Zähler durch `jahrestage`) exakt und wird erst beim Geld
einmal abgerundet. (2) Abs 2 geltende Fassung ist so gelesen: Beim unberechtigten Austritt wird nur vom
Ausmaß der ersten vier Wochen (24 Werktage) aliquotiert und davon der verbrauchte Urlaub abgezogen; der Wortlaut
(„fünfte und sechste Woche des Anspruchs“) lässt auch andere Lesarten zu (**Lesart**, nicht durch
Rechtsprechung belegt). (3) Der verbrauchte Jahresurlaub wird auf das aliquote Ausmaß angerechnet, die Zeitpunkte
des Verbrauchs und die Tagessätze liefert der Aufrufer. (4) „Soweit der Urlaubsanspruch noch nicht verjährt ist“ (Abs 3) ist
für den Tag der Beendigung gelesen: Ein Rest zählt, wenn eine Klage an diesem Tag noch rechtzeitig gewesen wäre
(`UrlG.Verjaehrung.verjaehrt`, mit der Lesart zum freien letzten Tag dort). Ist das `offen` (Karfreitag, Karenz, behauptete Hemmung
wie ein langer Krankenstand) und kommt es darauf an, gibt es keine Zahl (`none`). (5) Eine Karenz steht bei dem Rest, dessen Frist sie
verlängert (`Rest.karenz`): Sie kann nur eine Frist verlängern, die noch läuft. Ist ihr Beginn angegeben, prüft das
`UrlG.Verjaehrung.verjaehrt`; sonst gibt sie der Aufrufer nur dort an, wo die Frist bei ihrem Beginn noch lief.

## Nicht modelliert

* Teilzeit nach VKG, MSchG und §§ 14a, 14b AVRAG (Abs 4), Zusatzurlaub bei Nachtschwerarbeit (Abs 6, § 10a),
  Zeitausgleich statt Geld, Sonderzahlungen und Abfertigung, die Einzelheiten der unionsrechtlichen
  Hinweispflicht (Form und Zeitpunkt des Hinweises; siehe `AngG.Arbeitsvertrag`) und welcher Teil eines
  Urlaubsjahres als der unionsrechtlich gesicherte verbraucht gilt.
* Die Verjährung der Ersatzleistung selbst (drei Jahre ab Beendigung, RS0077943) und ihre Fälligkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 UrlG (Fassungen vor und nach 1. 11. 2022), OGH RS0133974 | `austritt_nie_mehr`, `nie_beides`, `austritt_neu_nie_weniger_als_alt`, `ersatz_hoechstens_aliquot`

namespace AustrianLawLean.UrlG.Ersatzleistung

open Anspruch

/-- Art der Beendigung des Arbeitsverhältnisses, soweit § 10 UrlG daran anknüpft. -/
inductive Beendigung where
  /-- Kündigung durch den Arbeitgeber. -/
  | kuendigungArbeitgeber
  /-- Kündigung durch den Arbeitnehmer. -/
  | kuendigungArbeitnehmer
  /-- Einvernehmliche Auflösung. -/
  | einvernehmlich
  /-- Zeitablauf bei Befristung. -/
  | zeitablauf
  /-- Entlassung ohne Verschulden des Arbeitnehmers. -/
  | entlassungOhneVerschulden
  /-- Begründeter vorzeitiger Austritt (wichtiger Grund). -/
  | begruendeterAustritt
  /-- Unberechtigter vorzeitiger Austritt (§ 10 Abs 1 Z 1, Abs 2). -/
  | unberechtigterAustritt
  /-- Verschuldete Entlassung (§ 10 Abs 1 Z 2). -/
  | verschuldeteEntlassung
  /-- Tod des Arbeitnehmers (§ 10 Abs 5). -/
  | tod
  deriving DecidableEq, Repr

/-- Das Urlaubsjahr, in dem das Arbeitsverhältnis endet. -/
structure Urlaubsjahr where
  /-- Urlaubsausmaß des Jahres in Werktagen (§ 2 Abs 1: 30 oder 36). -/
  ausmass : Nat
  /-- Tage der Dienstzeit in diesem Urlaubsjahr. -/
  dienstTage : Nat
  /-- Tage des gesamten Urlaubsjahres. -/
  jahrestage : Nat
  /-- Bereits verbrauchter Jahresurlaub in Werktagen. -/
  verbraucht : Nat
  deriving DecidableEq, Repr

/-- Ausmaß, von dem aliquotiert wird: das volle Ausmaß, beim unberechtigten Austritt nur die ersten vier
    Wochen, also höchstens 24 Werktage (§ 10 Abs 2 in der geltenden Fassung, Lesart des Modells). -/
def basis (b : Beendigung) (u : Urlaubsjahr) : Nat :=
  if b = .unberechtigterAustritt then min u.ausmass 24 else u.ausmass

/-- § 10 Abs 1 Satz 1 und 2: Ersatzleistung für das laufende Urlaubsjahr in Werktagen mal `jahrestage`
    (Zähler des Bruchs): aliquotes Ausmaß abzüglich des schon verbrauchten Jahresurlaubs, nie unter 0.
@key 10008376/p10/abs1/satz1, 10008376/p10/abs1/satz2, 10008376/p10/abs2 -/
def ersatzZaehler (b : Beendigung) (u : Urlaubsjahr) : Nat :=
  basis b u * u.dienstTage - u.verbraucht * u.jahrestage

/-- Ersatzleistung für das laufende Urlaubsjahr in Cent bei einem Tagessatz (Urlaubsentgelt je Werktag,
    Cent), einmal abgerundet. -/
def ersatzCent (b : Beendigung) (u : Urlaubsjahr) (tagessatz : Nat) : Nat :=
  ersatzZaehler b u * tagessatz / u.jahrestage

/-- Über das aliquote Ausmaß hinaus verbrauchter Urlaub, in Werktagen mal `jahrestage`. -/
def ueberverbrauchZaehler (u : Urlaubsjahr) : Nat :=
  u.verbraucht * u.jahrestage - u.ausmass * u.dienstTage

/-- § 10 Abs 1 Satz 3 und 4: Rückzuzahlen ist das zu viel erhaltene Urlaubsentgelt (Tagessatz zur Zeit des
    Verbrauchs, Cent) nur bei unberechtigtem vorzeitigem Austritt und verschuldeter Entlassung.
@key 10008376/p10/abs1/s1, 10008376/p10/abs1/satz3, 10008376/p10/abs1/z1, 10008376/p10/abs1/z2 -/
def rueckzahlungCent (b : Beendigung) (u : Urlaubsjahr) (tagessatz : Nat) : Nat :=
  if b = .unberechtigterAustritt ∨ b = .verschuldeteEntlassung then
    ueberverbrauchZaehler u * tagessatz / u.jahrestage
  else 0

/-- Beitrag eines Rests aus einem Vorjahr in Werktagen: `voll`, wenn er nicht verjährt ist, `verjaehrtRest`, wenn er verjährt ist. Ist das `offen`,
    gibt es nur dann eine Zahl, wenn beide gleich sind. -/
def beitragRest (v : Grundlagen.Wertung.Wertung) (voll verjaehrtRest : Nat) : Option Nat :=
  match v with
  | .nein => some voll
  | .ja => some verjaehrtRest
  | .offen => if voll = verjaehrtRest then some voll else none

/-- Summe der Beiträge; `none`, sobald ein Beitrag nicht feststeht. -/
def summeBeitraege : List (Option Nat) → Option Nat
  | [] => some 0
  | none :: _ => none
  | some a :: rest => (summeBeitraege rest).map (a + ·)

/-- Nicht verbrauchter Urlaub aus einem vorangegangenen Urlaubsjahr. -/
structure Rest where
  /-- Letzter Tag des Urlaubsjahres. -/
  ende : Grundlagen.Datum
  /-- Offene Werktage. -/
  werktage : Nat
  /-- Karenz, die die Verjährung dieses Rests verlängert (Annahme 5); `none`: keine. -/
  karenz : Option UrlG.Verjaehrung.Karenz
  deriving DecidableEq, Repr

/-- § 10 Abs 3: Ersatzleistung für Urlaub aus vorangegangenen Urlaubsjahren, in Werktagen: die am Tag der `beendigung` noch nicht
    verjährten Reste. `hemmungBehauptet` wie in `UrlG.Verjaehrung.verjaehrt`, für alle Reste gleich. `none`: Ob ein Rest verjährt ist, ist offen. Gilt bei jeder Beendigungsart.
    Ohne die Hinweispflicht des Arbeitgebers (RS0134421, EuGH C-120/21); mit ihr rechnet `vorjahreWerktageUnion`. -/
def vorjahreWerktage (k : Grundlagen.Fristende.Fristkalender) (reste : List Rest) (beendigung : Grundlagen.Datum) (hemmungBehauptet : Bool) :
    Option Nat :=
  summeBeitraege (reste.map (fun r => beitragRest (UrlG.Verjaehrung.verjaehrt k r.ende beendigung r.karenz hemmungBehauptet) r.werktage 0))

/-- § 10 Abs 3 mit OGH 8 ObA 23/23z (RS0134421): Ersatzleistung für Vorjahre in Werktagen, wenn der
    unionsrechtlich gesicherte Teil eines nach § 4 Abs 5 verjährten Rests zählt, solange der Arbeitgeber nicht
    zum Verbrauch aufgefordert und auf die drohende Verjährung hingewiesen hat (`hinweisErfolgt = false`).
    Je Eintrag: der Rest und wie viele seiner Werktage unionsrechtlich gesichert sind (höchstens
    vier Wochen je Jahr; Parameter des Aufrufers). Nicht verjährte Reste zählen voll; verjährte Reste nur mit dem
    gesicherten Teil und nur ohne Hinweis. Ein einziger Hinweis-Schalter gilt für alle Reste.
@key 10008376/p10/abs3 -/
def vorjahreWerktageUnion (k : Grundlagen.Fristende.Fristkalender) (reste : List (Rest × Nat)) (beendigung : Grundlagen.Datum)
    (hemmungBehauptet hinweisErfolgt : Bool) : Option Nat :=
  summeBeitraege (reste.map (fun (r, gesichert) =>
    beitragRest (UrlG.Verjaehrung.verjaehrt k r.ende beendigung r.karenz hemmungBehauptet) r.werktage (if hinweisErfolgt then 0 else min gesichert r.werktage)))

/-- § 10 Abs 5: Die Ersatzleistung gebührt den Erben, wenn das Arbeitsverhältnis durch Tod endet.
@key 10008376/p10/abs5 -/
def gebuehrtErben (b : Beendigung) : Bool := decide (b = .tod)

/-- Frühere Fassung des § 10 Abs 2 (bis 31. Oktober 2022), nur ihr **Wortlaut**: Bei Austritt ohne wichtigen
    Grund gebührt keine Ersatzleistung für das laufende Urlaubsjahr. Nach RS0133974 (OGH, EuGH C-233/20)
    war diese Regel für den Mindesturlaub von vier Wochen schon damals unanwendbar; die Funktion bildet den
    Wortlaut ab, nicht die damalige Rechtslage. -/
def ersatzZaehlerAlt (b : Beendigung) (u : Urlaubsjahr) : Nat :=
  if b = .unberechtigterAustritt then 0 else u.ausmass * u.dienstTage - u.verbraucht * u.jahrestage

/-! ### Beispiele -/

/-- Beispiel: Ausmaß 30, Dienstzeit 182 von 365 Tagen, 10 Werktage verbraucht, Tagessatz 100 Euro
    (10 000 Cent). Bei Kündigung durch den Arbeitnehmer: aliquot 14,96 Werktage, abzüglich 10 sind 4,96
    Werktage, also 495,89 Euro. Bei unberechtigtem Austritt wird nur von 24 Werktagen aliquotiert (11,97),
    abzüglich 10 sind 1,97 Werktage, also 196,71 Euro. Wer schon 15 Werktage verbraucht hat, bekommt nichts;
    er zahlt bei Kündigung nichts zurück, beim unberechtigten Austritt aber die 0,04 Werktage zu viel
    (4,10 Euro). -/
example :
    ersatzCent .kuendigungArbeitnehmer ⟨30, 182, 365, 10⟩ 10000 = 49589 ∧
    ersatzCent .unberechtigterAustritt ⟨30, 182, 365, 10⟩ 10000 = 19671 ∧
    ersatzCent .kuendigungArbeitnehmer ⟨30, 182, 365, 15⟩ 10000 = 0 ∧
    rueckzahlungCent .kuendigungArbeitnehmer ⟨30, 182, 365, 15⟩ 10000 = 0 ∧
    rueckzahlungCent .unberechtigterAustritt ⟨30, 182, 365, 15⟩ 10000 = 410 := by
  decide

/-- Beispiele zu Abs 3 und 5, Beendigung am 31. 3. 2027: Der Rest aus dem Urlaubsjahr bis 30. 9. 2026 (8 Werktage) zählt, der bis 30. 9. 2024 (12
    Werktage) ist verjährt: 8; mit zwölf Monaten Karenz ab 1. 9. 2026, als seine Frist noch lief, zählen beide (20), mit Karenz ab 1. 11. 2026 nicht. Am letzten Tag der Frist, 30. 9. 2026, zählen beide, am 1. 10. nur einer. Ende
    am Karfreitag, 26. 3. 2027, Beendigung am Dienstag nach Ostern: `none`. Behauptete Hemmung: `none`, wenn ein Rest sonst verjährt wäre. Nur der Tod
    gibt den Erben das Recht. -/
theorem vorjahre_beispiele :
    vorjahreWerktage (Grundlagen.Fristende.argKalender .offen) [⟨⟨2026, 9, 30⟩, 8, none⟩, ⟨⟨2024, 9, 30⟩, 12, none⟩] ⟨2027, 3, 31⟩ false = some 8 ∧
    vorjahreWerktage (Grundlagen.Fristende.argKalender .offen) [⟨⟨2026, 9, 30⟩, 8, some ⟨12, false, 365, some ⟨2026, 9, 1⟩⟩⟩, ⟨⟨2024, 9, 30⟩, 12, some ⟨12, false, 365, some ⟨2026, 9, 1⟩⟩⟩] ⟨2027, 3, 31⟩ false =
      some 20 ∧
    vorjahreWerktage (Grundlagen.Fristende.argKalender .offen) [⟨⟨2026, 9, 30⟩, 8, none⟩, ⟨⟨2024, 9, 30⟩, 12, some ⟨12, false, 365, some ⟨2026, 11, 1⟩⟩⟩] ⟨2027, 3, 31⟩ false = some 8 ∧
    vorjahreWerktage (Grundlagen.Fristende.argKalender .offen) [⟨⟨2026, 9, 30⟩, 8, none⟩, ⟨⟨2024, 9, 30⟩, 12, none⟩] ⟨2026, 9, 30⟩ false = some 20 ∧
    vorjahreWerktage (Grundlagen.Fristende.argKalender .offen) [⟨⟨2026, 9, 30⟩, 8, none⟩, ⟨⟨2024, 9, 30⟩, 12, none⟩] ⟨2026, 10, 1⟩ false = some 8 ∧
    vorjahreWerktage (Grundlagen.Fristende.argKalender .offen) [⟨⟨2025, 3, 26⟩, 8, none⟩] ⟨2027, 3, 30⟩ false = none ∧
    vorjahreWerktage (Grundlagen.Fristende.argKalender .offen) [⟨⟨2026, 9, 30⟩, 8, none⟩, ⟨⟨2024, 9, 30⟩, 12, none⟩] ⟨2027, 3, 31⟩ true = none ∧
    gebuehrtErben .tod = true ∧ gebuehrtErben .kuendigungArbeitgeber = false := by
  decide +kernel

/-- Beispiele zu OGH 8 ObA 23/23z, Beendigung am 31. 3. 2027: Der Rest von 8 Werktagen aus dem Urlaubsjahr bis 30. 9. 2024 (davon 8 unionsrechtlich
    gesichert) zählt ohne Hinweis des Arbeitgebers mit (12 Werktage zusammen mit einem Rest von 4), mit Hinweis
    nicht (4). Sind nur 5 der 8 gesichert, zählen 5; ist dazu eine Hemmung behauptet, steht die Zahl nicht fest. Sind alle 8 gesichert, kommt es auf die
    Hemmung nicht an. -/
theorem vorjahre_union_beispiele :
    vorjahreWerktageUnion (Grundlagen.Fristende.argKalender .offen) [(⟨⟨2026, 9, 30⟩, 4, none⟩, 4), (⟨⟨2024, 9, 30⟩, 8, none⟩, 8)] ⟨2027, 3, 31⟩ false false = some 12 ∧
    vorjahreWerktageUnion (Grundlagen.Fristende.argKalender .offen) [(⟨⟨2026, 9, 30⟩, 4, none⟩, 4), (⟨⟨2024, 9, 30⟩, 8, none⟩, 8)] ⟨2027, 3, 31⟩ false true = some 4 ∧
    vorjahreWerktageUnion (Grundlagen.Fristende.argKalender .offen) [(⟨⟨2024, 9, 30⟩, 8, none⟩, 5)] ⟨2027, 3, 31⟩ false false = some 5 ∧
    vorjahreWerktageUnion (Grundlagen.Fristende.argKalender .offen) [(⟨⟨2024, 9, 30⟩, 8, none⟩, 5)] ⟨2027, 3, 31⟩ true false = none ∧
    vorjahreWerktageUnion (Grundlagen.Fristende.argKalender .offen) [(⟨⟨2024, 9, 30⟩, 8, none⟩, 8)] ⟨2027, 3, 31⟩ true false = some 8 := by
  decide +kernel

/-! ### Sätze -/

/-- Befund (§ 10 Abs 1): Die Ersatzleistung für das laufende Jahr übersteigt nie das aliquote Ausmaß. -/
theorem ersatz_hoechstens_aliquot (b : Beendigung) (u : Urlaubsjahr) :
    ersatzZaehler b u ≤ u.ausmass * u.dienstTage := by
  unfold ersatzZaehler basis
  split
  · have : min u.ausmass 24 * u.dienstTage ≤ u.ausmass * u.dienstTage :=
      Nat.mul_le_mul_right _ (Nat.min_le_left _ _)
    omega
  · omega

/-- Befund (§ 10 Abs 1, 2): Beim unberechtigten Austritt gebührt nie mehr als bei jeder anderen
    Beendigung. -/
theorem austritt_nie_mehr (b : Beendigung) (u : Urlaubsjahr) :
    ersatzZaehler .unberechtigterAustritt u ≤ ersatzZaehler b u := by
  unfold ersatzZaehler basis
  by_cases h : b = .unberechtigterAustritt
  · simp [h]
  · simp only [h, ite_false, ite_true]
    have : min u.ausmass 24 * u.dienstTage ≤ u.ausmass * u.dienstTage :=
      Nat.mul_le_mul_right _ (Nat.min_le_left _ _)
    omega

/-- Befund (§ 10 Abs 1): Rückzahlung gibt es nur bei unberechtigtem Austritt und verschuldeter Entlassung. -/
theorem rueckzahlung_nur_bei_austritt_und_entlassung (b : Beendigung) (u : Urlaubsjahr) (t : Nat)
    (h1 : b ≠ .unberechtigterAustritt) (h2 : b ≠ .verschuldeteEntlassung) :
    rueckzahlungCent b u t = 0 := by
  simp [rueckzahlungCent, h1, h2]

/-- Befund (§ 10 Abs 1): Wer eine Ersatzleistung für das laufende Jahr bekommt, muss nichts zurückzahlen. -/
theorem nie_beides (b : Beendigung) (u : Urlaubsjahr) (t : Nat)
    (h : 0 < ersatzZaehler b u) : rueckzahlungCent b u t = 0 := by
  have h1 : ersatzZaehler b u ≤ u.ausmass * u.dienstTage := ersatz_hoechstens_aliquot b u
  have h2 : ueberverbrauchZaehler u = 0 := by
    unfold ersatzZaehler at h
    unfold ueberverbrauchZaehler
    have : basis b u * u.dienstTage ≤ u.ausmass * u.dienstTage := by
      unfold basis
      split
      · exact Nat.mul_le_mul_right _ (Nat.min_le_left _ _)
      · exact Nat.le_refl _
    omega
  simp [rueckzahlungCent, h2]

/-- Befund (Vergleich der Fassungen, § 10 Abs 2): Die geltende Fassung gibt dem Arbeitnehmer nie weniger als
    die frühere. -/
theorem austritt_neu_nie_weniger_als_alt (b : Beendigung) (u : Urlaubsjahr) :
    ersatzZaehlerAlt b u ≤ ersatzZaehler b u := by
  unfold ersatzZaehlerAlt ersatzZaehler basis
  by_cases h : b = .unberechtigterAustritt
  · simp [h]
  · simp [h]

/-- Befund (Vergleich der Fassungen): Bei Ausmaß 30, halbem Urlaubsjahr (Dienstzeit 180 von 360 Tagen)
    und noch nicht verbrauchtem Urlaub gibt es beim unberechtigten Austritt nach der geltenden Fassung
    12 Werktage (Zähler 12 mal 360 durch 360), nach der früheren 0. Bei einem anderen Ende sind beide
    Fassungen gleich (15 Werktage). -/
theorem austritt_neu_gegenueber_alt :
    ersatzZaehler .unberechtigterAustritt ⟨30, 180, 360, 0⟩ = 24 * 180 ∧
    ersatzZaehlerAlt .unberechtigterAustritt ⟨30, 180, 360, 0⟩ = 0 ∧
    ersatzZaehler .kuendigungArbeitnehmer ⟨30, 180, 360, 0⟩ =
      ersatzZaehlerAlt .kuendigungArbeitnehmer ⟨30, 180, 360, 0⟩ ∧
    ersatzZaehler .kuendigungArbeitnehmer ⟨30, 180, 360, 0⟩ = 15 * 360 := by
  decide

/-- Befund (§ 10 Abs 5): Die Ersatzleistung gebührt den Erben nur bei Beendigung durch Tod. -/
theorem erben_nur_bei_tod (b : Beendigung) : gebuehrtErben b = true ↔ b = .tod := by
  simp [gebuehrtErben]

end AustrianLawLean.UrlG.Ersatzleistung
