import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AngG.Arbeitsvertrag

/-!
# Urlaubsanspruch: Ausmaß, Anrechnung, Verbrauch, Verjährung, Erkrankung (§§ 2 bis 5 UrlG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Urlaubsgesetz (UrlG), CC BY 4.0. § 2
(`NOR40144614`), § 3 (`NOR40028855`), § 4 (`NOR40137145`), § 5 (`NOR12097974`).

Zitate:
* **§ 2 Abs 1 UrlG:** „Dem Arbeitnehmer gebührt für jedes Arbeitsjahr ein ununterbrochener bezahlter
  Urlaub. Das Urlaubsausmaß beträgt bei einer Dienstzeit von weniger als 25 Jahren 30 Werktage und
  erhöht sich nach Vollendung des 25. Jahres auf 36 Werktage.“
* **§ 2 Abs 2 UrlG:** „Der Anspruch auf Urlaub entsteht in den ersten sechs Monaten des ersten
  Arbeitsjahres im Verhältnis zu der im Arbeitsjahr zurückgelegten Dienstzeit, nach sechs Monaten in
  voller Höhe. Ab dem zweiten Arbeitsjahr entsteht der gesamte Urlaubsanspruch mit Beginn des
  Arbeitsjahres.“
* **§ 3 Abs 1 UrlG:** „Für die Bemessung des Urlaubsausmaßes sind Dienstzeiten bei demselben
  Arbeitgeber, die keine längeren Unterbrechungen als jeweils drei Monate aufweisen,
  zusammenzurechnen. Diese Zusammenrechnung unterbleibt jedoch, wenn die Unterbrechung durch eine
  Kündigung des Arbeitsverhältnisses seitens des Arbeitnehmers, durch einen vorzeitigen Austritt
  ohne wichtigen Grund oder eine vom Arbeitnehmer verschuldete Entlassung eingetreten ist.“
* **§ 3 Abs 2 UrlG** (Auszug): „Für die Bemessung des Urlaubsausmaßes sind anzurechnen: 1. die in
  einem anderen Arbeitsverhältnis oder einem Beschäftigungsverhältnis im Sinne des
  Heimarbeitsgesetzes 1960, BGBl. Nr. 105/61, im Inland zugebrachte Dienstzeit, sofern sie
  mindestens je sechs Monate gedauert hat; 2. die über die Erfüllung der allgemeinen Schulpflicht
  hinausgehende Zeit eines Studiums an einer inländischen allgemeinbildenden höheren oder einer
  berufsbildenden mittleren oder höheren Schule […] Mindestausmaß, höchstens jedoch im Ausmaß von
  vier Jahren. […] 3. die gewöhnliche Dauer eines mit Erfolg abgeschlossenen Hochschulstudiums bis
  zum Höchstausmaß von fünf Jahren; 4. Zeiten, für welche eine Haftentschädigung gemäß § 13a Abs. 1
  oder § 13c Abs. 1 des Opferfürsorgegesetzes 1947, BGBl. Nr. 183, gebührt. […] 5. Zeiten der
  Tätigkeit als Entwicklungshelfer […]; 6. Zeiten einer im Inlande zugebrachten selbständigen
  Erwerbstätigkeit, sofern sie mindestens je sechs Monate gedauert hat.“
* **§ 3 Abs 3 UrlG:** „Zeiten nach Abs. 2 Z 1, 5 und 6 sind insgesamt nur bis zum Höchstausmaß von
  fünf Jahren anzurechnen. Zeiten nach Z 2 sind darüber hinaus bis zu einem Höchstausmaß von
  weiteren zwei Jahren anzurechnen.“
* **§ 4 Abs 2 UrlG:** „Geschieht dies dennoch, gilt der Zeitraum der Arbeitsverhinderung nicht als
  Urlaub.“ (davor: für Zeiträume, in denen der Arbeitnehmer aus einem der im § 2 Entgeltfortzahlungsgesetz
  genannten Gründe verhindert ist, Anspruch auf Pflegefreistellung oder sonst auf Entgeltfortzahlung hat,
  „darf der Urlaubsantritt nicht vereinbart werden, wenn diese Umstände bereits bei Abschluß der
  Vereinbarung bekannt waren“.)
* **§ 4 Abs 3 UrlG:** „Der Urlaub kann in zwei Teilen verbraucht werden, doch muß ein Teil mindestens
  sechs Werktage betragen.“
* **§ 4 Abs 4 UrlG** (Auszug): „Hat der Arbeitnehmer in Betrieben, in denen ein für ihn zuständiger
  Betriebsrat errichtet ist, den von ihm gewünschten Zeitpunkt für den Antritt seines Urlaubes oder
  eines Urlaubsteiles in der Dauer von mindestens zwölf Werktagen dem Arbeitgeber mindestens drei
  Monate vorher bekanntgegeben und kommt eine Einigung zwischen dem Arbeitgeber und dem Arbeitnehmer
  nicht zustande, so sind die Verhandlungen unter Beiziehung des Betriebsrates fortzusetzen. Kommt
  auch dann keine Einigung zustande, so kann der Arbeitnehmer den Urlaub zu dem von ihm
  vorgeschlagenen Zeitpunkt antreten, es sei denn, der Arbeitgeber hat während eines Zeitraumes, der
  nicht mehr als acht und nicht weniger als sechs Wochen vor dem vom Arbeitnehmer vorgeschlagenen
  Zeitpunkt des Urlaubsantrittes liegen darf, wegen des Zeitpunktes des Urlaubsantrittes die Klage
  beim zuständigen Arbeitsgericht eingebracht.“
* **§ 4 Abs 5 UrlG:** „Der Urlaubsanspruch verjährt nach Ablauf von zwei Jahren ab dem Ende des
  Urlaubsjahres, in dem er entstanden ist. Diese Frist verlängert sich bei Inanspruchnahme einer
  Karenz gemäß dem Väter-Karenzgesetz (VKG), BGBl. Nr. 651/1989, oder gemäß dem Mutterschutzgesetz
  1979 (MSchG), BGBl. Nr. 221/1979, um den Zeitraum der Karenz.“
* **§ 5 Abs 1 UrlG:** „Erkrankt (verunglückt) ein Arbeitnehmer während des Urlaubes, ohne dies
  vorsätzlich oder grob fahrlässig herbeigeführt zu haben, so werden auf Werktage fallende Tage der
  Erkrankung, an denen der Arbeitnehmer durch die Erkrankung arbeitsunfähig war, auf das
  Urlaubsausmaß nicht angerechnet, wenn die Erkrankung länger als drei Kalendertage gedauert hat.“
* **§ 5 Abs 3 Satz 1 UrlG:** „Der Arbeitnehmer hat dem Arbeitgeber nach dreitägiger Krankheitsdauer
  die Erkrankung unverzüglich mitzuteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: OGH zu § 4 UrlG (76 Treffer am 4. 12. 2026).
* **OGH RS0134421** (`ECLI:AT:OGH0002:2023:RS0134421`, 8ObA23/23z): »Der unionsrechtlich gesicherte
  Urlaubsanspruch kann nicht verjähren, wenn der Arbeitgeber seiner Aufforderungs- und Hinweispflicht
  gegenüber dem Arbeitnehmer nicht nachgekommen ist.« Das Modell `AngG.Arbeitsvertrag` setzt das als
  `unionsrechtlicherUrlaubVerjaehrt` um; dieses Modul knüpft daran an (`verjaehrt_nach_para4`).
* **OGH RS0077520** (`ECLI:AT:OGH0002:1984:RS0077520`): »Ein Verfall von Urlaubsansprüchen kommt
  außerhalb der Verjährung grundsätzlich nicht in Betracht.«
* **OGH RS0077515** (`ECLI:AT:OGH0002:1995:RS0077515`): »Der Arbeitnehmer hat vom Entstehen des
  Urlaubsanspruches bis zum Ende der Verjährungsfrist insgesamt drei Jahre zur Geltendmachung zur
  Verfügung (Cerny, Urlaubsrecht, 121).« (Im Modell: Urlaubsjahr plus 24 Monate.)
* **OGH RS0077424** (`ECLI:AT:OGH0002:1983:RS0077424`): Eine verbindliche Vereinbarung über Antritt
  und Ende des Urlaubs bindet beide Teile; der Arbeitgeber kann nur aus besonders schwerwiegenden
  Gründen einseitig zurücktreten (nicht modelliert).

## Spannungen

### Verjährung des Urlaubs nach zwei Jahren: Der unionsrechtlich gesicherte Urlaub verjährt ohne Aufforderung und Hinweis des Arbeitgebers nicht
**Art:** Unionsrecht

**Wortlaut:** § 4 Abs 5 UrlG: „Der Urlaubsanspruch verjährt nach Ablauf von zwei Jahren ab dem Ende des Urlaubsjahres, in dem er entstanden ist.“ (`NOR40137145`). Der Wortlaut kennt keine Ausnahme für den Fall, dass der Arbeitgeber den Arbeitnehmer nicht zum Verbrauch aufgefordert und nicht auf die drohende Verjährung hingewiesen hat.

**Rechtsprechung:** OGH 8 ObA 23/23z, 27. 6. 2023, Rz 13 (RS0134421, `ECLI:AT:OGH0002:2023:RS0134421`, https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Justiz&Dokumentnummer=JJR_20230627_OGH0002_008OBA00023_23Z0000_000), unter Hinweis auf EuGH C-120/21, LB gegen TO: „Aufgrund dieser Entscheidung des EuGH steht nunmehr fest, dass der unionsrechtlich gesicherte Urlaubsanspruch nicht verjähren kann, wenn der Arbeitgeber seiner Aufforderungs- und Hinweispflicht gegenüber dem Arbeitnehmer nicht nachgekommen ist.“ Rechtssatz RS0134421: „Der unionsrechtlich gesicherte Urlaubsanspruch kann nicht verjähren, wenn der Arbeitgeber seiner Aufforderungs- und Hinweispflicht gegenüber dem Arbeitnehmer nicht nachgekommen ist.“ Anmerkung im RIS: „Vgl demgegenüber noch 8 ObA 62/18b ; 8 ObS 1/20k ; 8 ObS 2/20g .“ Welcher Teil des Urlaubs unionsrechtlich gesichert ist, sagt der Rechtssatz nicht; das Modul `UrlG.Ersatzleistung` nimmt die vier Wochen des Art 7 der Richtlinie 2003/88/EG an (Parameter).

**Modell:** Das Modell folgt der Rechtsprechung für den unionsrechtlich gesicherten Teil: `AngG.Arbeitsvertrag.unionsrechtlicherUrlaubVerjaehrt` verneint die Verjährung, solange kein Hinweis erfolgt ist (`UrlG.Anspruch.verjaehrt_nach_para4`). `UrlG.Verjaehrung.verjaehrt` gibt die Frist des § 4 Abs 5 nach dem reinen Wortlaut wieder. Der Unterschied am Beispiel: `UrlG.Anspruch.wortlaut_ne_unionsrecht` (Urlaubsjahr bis 30. 9. 2024, Klage am 1. 12. 2026, ohne Hinweis: nach dem Wortlaut verjährt, nach der Rechtsprechung nicht).

## Befunde

* **Das Ausmaß springt nur bei 25 Dienstjahren (`ausmass_nur_30_oder_36`):** Es gibt im Modell nur 30
  oder 36 Werktage; mit Vordienstzeiten ist die Schwelle von 300 Monaten früher erreicht
  (`vordienstzeiten_vorziehen_die_schwelle`: 18 Jahre im Betrieb, 5 Jahre Selbständigkeit und 4 Jahre
  Oberstufe ergeben 25 Jahre und damit 36 Werktage, weil von den 9 Jahren Vordienstzeit nur 7 zählen).
* **Obergrenzen der Anrechnung (`anrechnung_hoechstens_84_ohne_hochschule`):** Ohne Hochschulstudium und
  Haft werden höchstens 84 Monate (sieben Jahre) angerechnet, ganz gleich, wie lange die Vordienstzeiten
  sind (Lesart des Modells zu § 3 Abs 3, siehe Annahmen).
* **Teilung (`drei_teile_nie`, `teilung_beispiele`):** Drei oder mehr Teile sind nie zulässig; zwei Teile
  nur, wenn einer mindestens sechs Werktage hat.
* **Verjährung (`verjaehrt_nach_para4`):** Die gesetzliche Verjährung nach zwei Jahren ist genau der Fall
  ‚Hinweispflicht erfüllt‘ des Moduls `AngG.Arbeitsvertrag`. Die Frist rechnet `UrlG.Verjaehrung` in
  Kalendertagen, mit freiem letzten Tag, Karenz und Hemmung.
* **Erkrankung im Urlaub (`erkrankung_beispiele`, `angerechnet_hoechstens_urlaub`):** Drei Kalendertage
  Krankheit lassen den Urlaub unberührt, ab dem vierten werden die Werktage nicht angerechnet (die
  Entscheidung selbst trifft `AngG.Arbeitsvertrag.pruefeKrankheitImUrlaub`, hier nur die Rechnung).

**Annahmen:** (1) Dienstzeiten sind ganze Monate; das Ausmaß richtet sich nach den Dienstmonaten zu Beginn
des Urlaubsjahres (§ 2 Abs 2: der gesamte Anspruch entsteht mit Beginn des Arbeitsjahres). (2) Die
Höchstgrenzen des § 3 Abs 3 sind so gelesen: Zeiten nach Z 1, 5 und 6 zählen bis 60 Monate; Schulzeit
(Z 2, höchstens 48 Monate) füllt zunächst den Rest dieser 60 Monate, und was darüber liegt, zählt bis zu
weiteren 24 Monaten. Das ist eine **Lesart** des Wortlauts („darüber hinaus“); eine Rechtsprechungsstelle
dazu wurde hier nicht gesucht. Hochschulstudium (Z 3) und Haftzeit (Z 4) sind im Wortlaut des Abs 3 nicht
genannt und werden daher nur nach Z 3 begrenzt. (3) Überschneidende Zeiten (Abs 4) liefert der Aufrufer
schon bereinigt. (4) Der Anspruch im ersten Arbeitsjahr wird als Bruch (Zähler, Nenner) geführt; wie
Bruchteile von Urlaubstagen gerundet werden, regelt § 2 nicht und ist nicht modelliert.

## Nicht modelliert

* Die Nachweise der Schulzeiten (Mindestausmaß nach den schulrechtlichen Vorschriften, ausländische
  Schulen), der Urlaubsantritt nach § 4 Abs 1 (Vereinbarung, Rücksichtnahme, RS0077424), Umstellung auf das
  Kalenderjahr (§ 2 Abs 4), Teilzeit, Pflegefreistellung, Zusatzurlaub (§ 10a UrlG).
* Die Beweislast und die Formalien der Erkrankungsmitteilung (§ 5 Abs 3 Satz 3 bis 6); sie gehen als
  Bool in `pruefeKrankheitImUrlaub` ein.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 bis 5 UrlG, OGH RS0134421, RS0077520, RS0077515 | `ausmass_nur_30_oder_36`, `anrechnung_hoechstens_84_ohne_hochschule`, `drei_teile_nie`, `verjaehrt_nach_para4`, `wortlaut_ne_unionsrecht`

namespace AustrianLawLean.UrlG.Anspruch

open AngG.Arbeitsvertrag

/-- Summe einer Liste natürlicher Zahlen. -/
def summe : List Nat → Nat
  | [] => 0
  | x :: xs => x + summe xs

/-- Nur die Einzelzeiten, die mindestens sechs Monate gedauert haben (§ 3 Abs 2 Z 1 und Z 6).
@key 10008376/p3/abs2/z1 -/
def zeitenAb6 (zeiten : List Nat) : Nat := summe (zeiten.filter (fun z => decide (6 ≤ z)))

/-- Die anrechenbaren Zeiten nach § 3 Abs 2 UrlG, in ganzen Monaten. -/
structure Anrechnung where
  /-- Z 1: im Inland in anderen Arbeitsverhältnissen zugebrachte Dienstzeiten, je Zeit in Monaten
      (zählt nur bei mindestens sechs Monaten je Zeit). -/
  anderesArbeitsverhaeltnis : List Nat := []
  /-- Z 5: Tätigkeit als Entwicklungshelfer, Monate. -/
  entwicklungshilfe : Nat := 0
  /-- Z 6: im Inland zugebrachte selbständige Erwerbstätigkeit, je Zeit in Monaten (mindestens sechs). -/
  selbstaendig : List Nat := []
  /-- Z 2: Studium an AHS, BMS, BHS oder Akademie über die Schulpflicht hinaus, Monate im
      Mindestausmaß (höchstens 48 Monate zählen). -/
  schule : Nat := 0
  /-- Z 3: gewöhnliche Dauer eines abgeschlossenen Hochschulstudiums, Monate (höchstens 60). -/
  hochschule : Nat := 0
  /-- Z 4: Zeiten, für die Haftentschädigung gebührt, Monate. -/
  haft : Nat := 0
  deriving DecidableEq, Repr

/-- § 3 Abs 3 Satz 1: Zeiten nach Z 1, 5 und 6 zusammen, **vor** der Höchstgrenze von fünf Jahren (die Grenze wendet
    `Anrechnung.monate` an). -/
def Anrechnung.einsFuenfSechs (a : Anrechnung) : Nat :=
  zeitenAb6 a.anderesArbeitsverhaeltnis + a.entwicklungshilfe + zeitenAb6 a.selbstaendig

/-- Angerechnete Monate nach § 3 Abs 2 und 3 (Lesart des Modells, siehe Annahmen): Z 1, 5, 6 bis 60
    Monate; Schulzeit (Z 2, bis 48 Monate) füllt den Rest bis 60 Monate, darüber bis zu 24 Monate
    weitere; dazu Hochschulstudium (Z 3, bis 60 Monate) und Haftzeit (Z 4).
@key 10008376/p3/abs2/satz1, 10008376/p3/abs2/z2/satz1, 10008376/p3/abs2/z3, 10008376/p3/abs2/z4/satz1, 10008376/p3/abs2/z5, 10008376/p3/abs2/z6, 10008376/p3/abs3/satz1, 10008376/p3/abs3/satz2 -/
def Anrechnung.monate (a : Anrechnung) : Nat :=
  let x := min a.einsFuenfSechs 60
  let z := min a.schule 48
  min (x + z) 60 + min ((x + z) - 60) 24 + min a.hochschule 60 + a.haft

/-- § 3 Abs 1: Dienstzeiten bei demselben Arbeitgeber werden zusammengerechnet, wenn die Unterbrechung
    höchstens drei Monate dauerte und nicht vom Arbeitnehmer verursacht wurde (Kündigung durch ihn,
    Austritt ohne wichtigen Grund, von ihm verschuldete Entlassung).
@key 10008376/p3/abs1/satz1, 10008376/p3/abs1/satz2 -/
def zusammenrechnung (unterbrechungMonate : Nat) (vomArbeitnehmerVerursacht : Bool) : Bool :=
  decide (unterbrechungMonate ≤ 3) && !vomArbeitnehmerVerursacht

/-- Dienstzeit für das Ausmaß in Monaten: Dienstzeit beim Arbeitgeber (schon zusammengerechnet) plus
    angerechnete Zeiten (§ 3 Abs 2). -/
def dienstzeitMonate (beimArbeitgeber : Nat) (a : Anrechnung) : Nat := beimArbeitgeber + a.monate

/-- § 2 Abs 1: Urlaubsausmaß in Werktagen bei `monate` Dienstzeit zu Beginn des Urlaubsjahres:
    30 Werktage, nach Vollendung des 25. Jahres (300 Monate) 36 Werktage.
@key 10008376/p2/abs1/satz1, 10008376/p2/abs1/satz2 -/
def ausmass (monate : Nat) : Nat := jahresurlaubWerktage (monate / 12)

/-- § 2 Abs 2: Anspruch im ersten Arbeitsjahr als Bruch (Zähler, Nenner) in Werktagen: in den ersten
    sechs Monaten im Verhältnis der zurückgelegten Dienstzeit (`tage` von `jahrestage`), nach sechs
    Monaten in voller Höhe (`wartezeitErfuellt`). Ab dem zweiten Arbeitsjahr: `anspruchAbZweitemJahr`.
@key 10008376/p2/abs2/satz1 -/
def anspruchErstesJahr (ausmassWerktage tage jahrestage : Nat) (wartezeitErfuellt : Bool) : Nat × Nat :=
  if wartezeitErfuellt then (ausmassWerktage * jahrestage, jahrestage)
  else (ausmassWerktage * tage, jahrestage)

/-- § 2 Abs 2 Satz 2: Ab dem zweiten Arbeitsjahr entsteht der gesamte Anspruch mit Beginn des Arbeitsjahres (Werktage).
    `none`: im ersten Arbeitsjahr gilt Satz 1 (`anspruchErstesJahr`).
@key 10008376/p2/abs2/satz2 -/
def anspruchAbZweitemJahr (ausmassWerktage arbeitsjahr : Nat) : Option Nat :=
  if 2 ≤ arbeitsjahr then some ausmassWerktage else none

/-- Vergleich zweier Brüche: `a/b ≤ c/d`. -/
def bruchLe (p q : Nat × Nat) : Bool := decide (p.1 * q.2 ≤ q.1 * p.2)

/-- § 4 Abs 3: Der Urlaub kann in zwei Teilen verbraucht werden, ein Teil mindestens sechs Werktage.
    `teile` sind die Teile in Werktagen (ein ungeteilter Urlaub ist ein Teil).
@key 10008376/p4/abs3 -/
def teilungZulaessig (teile : List Nat) : Bool :=
  decide (teile.length ≤ 2) && (decide (teile.length < 2) || teile.any (fun t => decide (6 ≤ t)))

/-- Ein Grund, aus dem § 4 Abs 2 Satz 1 den Urlaubsantritt ausschließt. -/
inductive Verhinderungsgrund where
  /-- einer der in § 2 EFZG genannten Gründe (etwa Krankheit) -/
  | paragraf2Efzg
  | pflegefreistellung
  /-- sonstiger Anspruch auf Entgeltfortzahlung bei Entfall der Arbeitsleistung -/
  | sonstigeEntgeltfortzahlung
  /-- keiner der genannten Gründe -/
  | keiner
  deriving DecidableEq, Repr

/-- § 4 Abs 2: Zählt der vereinbarte Zeitraum als Urlaub? `nein`, wenn er auf einen der Gründe fällt, die bei der
    Vereinbarung schon bekannt waren. Sonst sagt der Absatz nichts (`offen`): Erkrankt man erst im Urlaub, kann § 5 oder
    § 16 (RS0116927) den Urlaub unterbrechen.
@key 10008376/p4/abs2/satz1, 10008376/p4/abs2/satz2 -/
def zaehltAlsUrlaub (grund : Verhinderungsgrund) (beiVereinbarungBekannt : Bool) : Grundlagen.Wertung.Wertung :=
  if grund != .keiner && beiVereinbarungBekannt then .nein else .offen

/-- § 4 Abs 4: Der Arbeitnehmer darf den Urlaub zum vorgeschlagenen Zeitpunkt antreten, wenn (1) ein
    zuständiger Betriebsrat errichtet ist, (2) der Urlaub oder Urlaubsteil mindestens zwölf Werktage
    dauert, (3) er den Wunsch mindestens drei Monate vorher bekanntgegeben hat, (4) auch nach
    Verhandlungen mit dem Betriebsrat keine Einigung zustande kam und (5) der Arbeitgeber nicht sechs bis
    acht Wochen vor dem Antritt Klage erhoben hat (`klageWochenVorAntritt`: `none` keine Klage).
@key 10008376/p4/abs4/satz1 -/
def selbstantrittMoeglich (betriebsratErrichtet : Bool) (teilWerktage monateVorher : Nat)
    (keineEinigung : Bool) (klageWochenVorAntritt : Option Nat) : Bool :=
  betriebsratErrichtet && decide (12 ≤ teilWerktage) && decide (3 ≤ monateVorher) && keineEinigung &&
  (match klageWochenVorAntritt with
   | none => true
   | some w => !(decide (6 ≤ w) && decide (w ≤ 8)))

/-- § 5 Abs 1: Von `urlaubWerktage` Urlaub gelten nach einer Erkrankung während des Urlaubs so viele als
    verbraucht: Die Krankheitswerktage werden nicht angerechnet, wenn die Voraussetzungen des § 5 Abs 1
    bis 3 vorliegen (Entscheidung: `AngG.Arbeitsvertrag.pruefeKrankheitImUrlaub`).
@key 10008376/p5/abs1, 10008376/p5/abs2 -/
def urlaubstageAngerechnet (urlaubWerktage krankheitWerktage krankheitsKalendertage : Nat)
    (vorsatzOderGrobeFahrlaessigkeit erwerbstaetigkeitAbs2 meldeUndNachweisErfuellt : Bool) : Nat :=
  match pruefeKrankheitImUrlaub krankheitsKalendertage vorsatzOderGrobeFahrlaessigkeit
      erwerbstaetigkeitAbs2 meldeUndNachweisErfuellt with
  | .unterbrochenKeineVerlaengerung => urlaubWerktage - krankheitWerktage
  | .keineUnterbrechung => urlaubWerktage

/-! ### Beispiele -/

/-- Beispiele zu § 2 Abs 1: 24 Dienstjahre 30 Werktage, 25 Dienstjahre 36 Werktage. -/
example : ausmass (24 * 12 + 11) = 30 ∧ ausmass (25 * 12) = 36 ∧ ausmass 0 = 30 := by decide

/-- Beispiele zu § 3 Abs 1: drei Monate Unterbrechung zählen noch, vier nicht, und auch drei nicht, wenn
    der Arbeitnehmer selbst gekündigt hat. -/
example : zusammenrechnung 3 false = true ∧ zusammenrechnung 4 false = false ∧
    zusammenrechnung 3 true = false := by decide

/-- Beispiel zu § 3 Abs 2 und 3: zwei Jahre Selbständigkeit, vier Jahre Oberstufe, drei Jahre
    Hochschule. Zeiten unter sechs Monaten (5 Monate) zählen nicht. -/
example :
    ({ selbstaendig := [24, 5], schule := 48, hochschule := 36 } : Anrechnung).monate = 24 + 48 + 36 := by
  decide

/-- Jahresanspruch im ersten Arbeitsjahr: nach drei Monaten (91 von 365 Tagen) ein Viertel, nach sechs
    Monaten voll. -/
example :
    anspruchErstesJahr 30 91 365 false = (30 * 91, 365) ∧
    anspruchErstesJahr 30 200 365 true = (30 * 365, 365) ∧
    bruchLe (anspruchErstesJahr 30 91 365 false) (anspruchErstesJahr 30 91 365 true) = true := by
  decide

/-- Beispiel zu § 4 Abs 4: mit Betriebsrat, 12 Werktage, vier Monate vorher, keine Einigung, keine Klage:
    Selbstantritt; mit Klage sieben Wochen vorher nicht; mit Klage zehn Wochen vorher (zu früh) doch;
    ohne Betriebsrat nie. -/
example :
    selbstantrittMoeglich true 12 4 true none = true ∧
    selbstantrittMoeglich true 12 4 true (some 7) = false ∧
    selbstantrittMoeglich true 12 4 true (some 10) = true ∧
    selbstantrittMoeglich false 12 4 true none = false ∧
    selbstantrittMoeglich true 11 4 true none = false ∧
    selbstantrittMoeglich true 12 2 true none = false := by
  decide

/-- Beispiel zu § 4 Abs 2: War der Krankenstand bei der Vereinbarung bekannt, zählt der Zeitraum nicht als Urlaub; war er nicht
    bekannt oder liegt kein genannter Grund vor, entscheidet dieser Absatz nichts. -/
example : zaehltAlsUrlaub .paragraf2Efzg true = .nein ∧ zaehltAlsUrlaub .pflegefreistellung true = .nein ∧
    zaehltAlsUrlaub .sonstigeEntgeltfortzahlung true = .nein ∧ zaehltAlsUrlaub .paragraf2Efzg false = .offen ∧
    zaehltAlsUrlaub .keiner true = .offen := by decide

/-- Beispiel zu § 2 Abs 2 Satz 2: ab dem zweiten Arbeitsjahr der volle Anspruch, im ersten nichts aus diesem Satz. -/
example : anspruchAbZweitemJahr 30 2 = some 30 ∧ anspruchAbZweitemJahr 36 7 = some 36 ∧ anspruchAbZweitemJahr 30 1 = none := by
  decide

/-! ### Sätze -/

/-- Befund (§ 2 Abs 1): Das Ausmaß ist immer 30 oder 36 Werktage. -/
theorem ausmass_nur_30_oder_36 (m : Nat) : ausmass m = 30 ∨ ausmass m = 36 := by
  unfold ausmass jahresurlaubWerktage
  split <;> simp

/-- Befund (§ 2 Abs 1): Mehr Dienstzeit gibt nie weniger Urlaub. -/
theorem ausmass_monoton (a b : Nat) (h : a ≤ b) : ausmass a ≤ ausmass b := by
  unfold ausmass jahresurlaubWerktage
  have : a / 12 ≤ b / 12 := Nat.div_le_div_right h
  split <;> split <;> omega

/-- Befund (§ 3 Abs 2 und 3): Mehr angerechnete Zeit gibt nie weniger Urlaub. -/
theorem mehr_dienstzeit_nie_weniger_urlaub (a b : Nat) (h : a ≤ b) (x : Anrechnung) :
    ausmass (dienstzeitMonate a x) ≤ ausmass (dienstzeitMonate b x) :=
  ausmass_monoton _ _ (by unfold dienstzeitMonate; omega)

/-- Befund (§ 3 Abs 3, Lesart des Modells): Ohne Hochschulstudium (Z 3) und Haftzeit (Z 4) werden höchstens
    84 Monate, also sieben Jahre, angerechnet, wie lang die Vordienstzeiten auch sind. -/
theorem anrechnung_hoechstens_84_ohne_hochschule (a : Anrechnung) (h3 : a.hochschule = 0)
    (h4 : a.haft = 0) : a.monate ≤ 84 := by
  unfold Anrechnung.monate
  simp only [h3, h4]
  omega

/-- Befund: Vordienstzeiten ziehen die Schwelle von 25 Jahren vor. 18 Jahre im Betrieb (216 Monate), fünf
    Jahre selbständig (60 Monate) und vier Jahre Oberstufe (48 Monate): Angerechnet werden 60 Monate und
    von der Schulzeit weitere 24 (Lesart des Modells zu § 3 Abs 3), also 84 Monate; zusammen 300 Monate =
    25 Jahre und damit 36 statt 30 Werktage. Ohne Vordienstzeiten bleibt es bei 30, und mit nur 17 Jahren im
    Betrieb fehlt ein Jahr. -/
theorem vordienstzeiten_vorziehen_die_schwelle :
    ausmass (dienstzeitMonate 216 { selbstaendig := [60], schule := 48 }) = 36 ∧
    ausmass (dienstzeitMonate 216 {}) = 30 ∧
    ausmass (dienstzeitMonate 204 { selbstaendig := [60], schule := 48 }) = 30 := by
  decide

/-- Befund (§ 4 Abs 3): Drei oder mehr Teile sind nie zulässig. -/
theorem drei_teile_nie (a b c : Nat) (rest : List Nat) :
    teilungZulaessig (a :: b :: c :: rest) = false := by
  simp [teilungZulaessig]

/-- Beispiele zu § 4 Abs 3: ein Block, 6 + 24, 3 + 27 (ein Teil ist lang genug) zulässig; 5 + 5 nicht;
    drei Teile nicht. -/
theorem teilung_beispiele :
    teilungZulaessig [30] = true ∧ teilungZulaessig [6, 24] = true ∧ teilungZulaessig [3, 27] = true ∧
    teilungZulaessig [5, 5] = false ∧ teilungZulaessig [10, 10, 10] = false := by
  decide

/-- Befund (§ 4 Abs 5): Die gesetzliche Verjährung (`UrlG.Verjaehrung.verjaehrt`) ist genau der Fall ‚Hinweispflicht erfüllt‘ des
    Moduls `AngG.Arbeitsvertrag.unionsrechtlicherUrlaubVerjaehrt`; ohne Hinweis verjährt dort der
    unionsrechtlich gesicherte Anspruch nie (OGH RS0134421). -/
theorem verjaehrt_nach_para4 (k : Grundlagen.Fristende.Fristkalender) (ende klage : Grundlagen.Datum)
    (karenz : Option UrlG.Verjaehrung.Karenz) (h : Bool) :
    unionsrechtlicherUrlaubVerjaehrt k ende klage karenz h true = UrlG.Verjaehrung.verjaehrt k ende klage karenz h ∧
    unionsrechtlicherUrlaubVerjaehrt k ende klage karenz h false = .nein := by
  simp [unionsrechtlicherUrlaubVerjaehrt]

/-- Spannung (§ 4 Abs 5 gegen OGH 8 ObA 23/23z, RS0134421): Urlaubsjahr bis 30. 9. 2024, Klage am 1. 12. 2026: Der Anspruch ist
    nach dem Wortlaut verjährt (`UrlG.Verjaehrung.verjaehrt`), der unionsrechtlich gesicherte Anspruch ohne
    Aufforderung und Hinweis des Arbeitgebers aber nicht (`unionsrechtlicherUrlaubVerjaehrt` mit
    `false`). Mit Hinweis stimmen beide überein (`verjaehrt_nach_para4`). -/
theorem wortlaut_ne_unionsrecht :
    UrlG.Verjaehrung.verjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 12, 1⟩ none false = .ja ∧
    unionsrechtlicherUrlaubVerjaehrt (Grundlagen.Fristende.argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 12, 1⟩ none false false = .nein := by
  decide +kernel

/-- Befund (§ 5 Abs 1): Es gelten nie mehr Urlaubstage als verbraucht, als Urlaub war. -/
theorem angerechnet_hoechstens_urlaub (u k kt : Nat) (a b c : Bool) :
    urlaubstageAngerechnet u k kt a b c ≤ u := by
  unfold urlaubstageAngerechnet
  split <;> omega

/-- Beispiele zu § 5 Abs 1 bis 3: Bei 12 Werktagen Urlaub und 5 Krankheitswerktagen gelten bei sieben
    Kalendertagen Krankheit nur 7 Tage als verbraucht, bei drei Kalendertagen alle 12; ohne rechtzeitige
    Meldung und Nachweis ebenfalls alle 12. -/
theorem erkrankung_beispiele :
    urlaubstageAngerechnet 12 5 7 false false true = 7 ∧
    urlaubstageAngerechnet 12 3 3 false false true = 12 ∧
    urlaubstageAngerechnet 12 5 7 false false false = 12 := by
  decide

end AustrianLawLean.UrlG.Anspruch
