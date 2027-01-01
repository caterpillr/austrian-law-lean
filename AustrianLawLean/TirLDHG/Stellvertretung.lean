import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Lehrer-Diensthoheitsgesetz 2014: Sonderurlaub durch den Schulleiter, Stellvertreter des Schulleiters, Vorschlagsfristen, Berichte über Leiter

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Lehrer-Diensthoheitsgesetz 2014, Tiroler (Gesetzesnummer 20000562), geltende Fassung am 30. Dezember 2026 (Text aus dem
Zwischenspeicher des Projekts). § 2 `LTI40041343` (seit 1. 1. 2019), § 3 `LTI40041247` (seit 1. 9. 2018), § 5 `LTI40041344` (seit 1. 1. 2019), § 6 `LTI40046681` (seit
1. 1. 2022), § 10 `LTI40046680` (seit 23. 11. 2021).

## Geltungsbeginn

* **§ 2 Abs 2 lit b:** wortgleich seit 1. Jänner 2015 (`LTI40036427`, gelesen).
* **§ 3:** Die Abs 1 bis 5 sind in der Fassung 1. 1. 2015 bis 31. 8. 2018 (`LTI40036428`, gelesen) wortgleich. Die Abs 6 und 7 über
  Schulcluster fehlen dort: Sie gelten seit 1. September 2018. Vor dem 1. Jänner 2015 (Inkrafttreten des Gesetzes, § 37) ist nichts abgeglichen.
* **§ 5:** Die Fassung bis 31. 12. 2018 (`LTI40041248`) nennt statt der Bildungsdirektion den Schulaufsichtsdienst beim Amt des
  Landesschulrates; die Funktion gibt davor `nichtModelliert` aus.
* **§ 6 Abs 3, § 10 Abs 3:** Der Satz über die Vorschlagsfristen (acht und vier Wochen) steht schon in den Fassungen von 2015
  (`LTI40036431`, `LTI40036435`, gelesen).

## Zitate

* **§ 3 Abs 1:** „An Volksschulen, die für mindestens drei Lehrer Stammschule sind, an sonstigen allgemein bildenden Pflichtschulen sowie an
  Berufsschulen, an denen kein ständiger Stellvertreter bestellt ist, ist ein Lehrer als Stellvertreter des Schulleiters zu bestellen.“
* **§ 3 Abs 2:** „Als Stellvertreter des Schulleiters dürfen nur Lehrer bestellt werden, die persönlich und fachlich für die Erfüllung der mit
  dieser Funktion verbundenen Aufgaben geeignet sind.“
* **§ 3 Abs 3:** „Der Schulleiter ist zu ersuchen, einen Vorschlag innerhalb von vier Wochen zu erstatten.“ „Wird ein Vorschlag nicht
  rechtzeitig erstattet, so ist die Bestellung ohne Vorschlag vorzunehmen.“
* **§ 3 Abs 4:** „Der Stellvertreter des Schulleiters ist seiner Funktion zu entheben, wenn …“
* **§ 3 Abs 7:** „… so endet mit der Errichtung des Schulclusters die Funktion der an den im Abs. 1 genannten verbundenen Schulen allenfalls
  im Amt befindlichen Stellvertreter.“
* **§ 6 Abs 3:** „Die Landesregierung hat spätestens acht Wochen vor dem Ablauf der Funktionsdauer (§ 14) der betreffenden Mitglieder die
  Zentralausschüsse zu ersuchen, innerhalb von vier Wochen Vorschläge zu erstatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Lesart Fristende:** Ob ein Fristende am Wochenende oder Feiertag nach § 33 Abs 2 AVG oder Art 5 EuFrÜb verschoben wird, sagt das Gesetz für
  diese Fristen nicht. Gerechnet wird mit beiden Regeln (`Grundlagen.Fristende.endeAvgOderArt5`): Samstag und Sonntag
  verschieben beide, `offen` ist nur, was zwischen ihnen liegt (etwa Karfreitag).
* **Lesart Einlangen:** Gerechnet wird mit dem Tag des Einlangens; ob die Tage der Postaufgabe genügen (§ 33 Abs 3 AVG), ist nicht geprüft.
* **Lesart Beginn:** Die vier Wochen laufen ab dem Tag des Ersuchens, der letzte Tag ist der 28. Tag danach.
* **Lesart Vorfrist (acht Wochen):** Die Frist läuft rückwärts vom Ablauf der Funktionsdauer und rückt nie auf den nächsten Werktag.
  `ablauf` ist der erste Tag danach. Ob am 56. Tag davor noch acht volle Wochen bleiben, hängt an der Zählweise: bis zum 57. Tag
  davor `ja`, nach dem 56. `nein`, dazwischen `offen` (ebenso an freien Tagen).
* **Lesart Frühjahr 2020:** Ob die COVID-19-Gesetze die vierwöchige Vorschlagsfrist hemmten oder unterbrachen, ist nicht geprüft: Für Fristen,
  die in die Zeit vom 22. März bis 30. April 2020 reichen, gibt `ohneVorschlag` statt `ja` nur `offen`.
* **Lesart Volksschule mit zwei Lehrern:** Abs 1 nennt für Volksschulen ‚mindestens drei Lehrer‘. Für Volksschulen mit weniger Lehrern ordnet
  Abs 1 keine Bestellung an (`nichtAngeordnet`); ob eine Bestellung trotzdem zulässig ist, sagt er nicht.

## Befunde

* **Nach dem spätesten Ende der Frist ist ohne Vorschlag zu bestellen.** Wann am Wochenende Schluss ist, bleibt offen; danach ist
  ein fehlender Vorschlag sicher verspätet (`ohneVorschlag_nach_ende`).
* **Cluster mit Bundesschulen beendet die Stellvertretung, der Pflichtschul-Cluster ersetzt sie.** In beiden Fällen endet die Funktion der
  Stellvertreter an den verbundenen Schulen; nur im Pflichtschul-Cluster ist ein Stellvertreter der Cluster-Leitung zu bestellen (Abs 6 und 7).
* **Eignung ist notwendig, nicht hinreichend:** Abs 2 verbietet die Bestellung Ungeeigneter, ein Ja ist er nicht.

## Rechtsprechung

Suche im RIS am 31. 12. 2026 (VwGH, LVwG, VfGH): Die Normsuche ‚LDHG Tir 2014‘ hat keinen Treffer. In den Entscheidungstexten nennt eine
Entscheidung des LVwG Tirol (LVwG-2017/37/2119-10) das Gesetz, zu § 2. Zum Vorgänger ‚LDHG Tir 1998‘ führt die Normsuche des VwGH zwei
Rechtssätze zu dessen §§ 2 und 10. Unter diesen Suchen keine Rechtsprechung zu §§ 3, 5, 6 und 10 des geltenden Gesetzes, soweit die Funktionen hier rechnen.

## Nicht modelliert

* **§ 3 Abs 5:** Die Vertretung im Verhinderungsfall richtet sich nach ‚den allgemeinen dienstrechtlichen Vorschriften‘.
* **§ 3 Abs 6 letzter Satz:** Wer den Stellvertreter des Clusterleiters vertritt.
* **§ 1, § 2 Abs 1, Abs 2 lit a und c, Abs 3:** Zuständigkeiten ohne eigene Zahl.
* **Lesart ständiger Stellvertreter:** Dass Schulen mit ständigem Stellvertreter keinen weiteren brauchen, wird auch auf Volksschulen
  und andere allgemeinbildende Pflichtschulen angewandt.
-/

-- Modultabelle: § 2 Abs 2 lit b, § 3, § 5, § 6 Abs 3, § 10 Abs 3 Lehrer-Diensthoheitsgesetz 2014 (Tirol): Stellvertretung des Schulleiters, Vorschlagsfristen | `ohneVorschlag_nach_ende`

namespace AustrianLawLean.TirLDHG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der Fassung von § 3 Abs 6 und 7 (Schulcluster): 1. September 2018 (`LTI40041247`). -/
def geltungsbeginnCluster : Datum := ⟨2018, 9, 1⟩

/-- Inkrafttreten des Gesetzes (§ 37 Abs 1): 1. Jänner 2015. -/
def geltungsbeginnGesetz : Datum := ⟨2015, 1, 1⟩

/-- Arten der Schule, an der § 3 und § 30 anknüpfen. -/
inductive Schulart where
  /-- Öffentliche Volksschule. -/
  | volksschule
  /-- Andere allgemein bildende Pflichtschule (Mittelschule, Sonderschule, Polytechnische Schule). -/
  | sonstigePflichtschule
  /-- Berufsschule (berufsbildende Pflichtschule). -/
  | berufsschule
  /-- Land- und forstwirtschaftliche Berufs- oder Fachschule. -/
  | landwirtschaftlich
  deriving DecidableEq, Repr

/-- Ergebnis der Pflicht zur Bestellung eines Stellvertreters. -/
inductive Bestellpflicht where
  /-- Abs 1 ordnet die Bestellung an. -/
  | angeordnet
  /-- Abs 1 ordnet sie nicht an (er sagt nichts darüber, ob sie zulässig wäre). -/
  | nichtAngeordnet
  /-- Die Schule ist in Abs 1 nicht genannt (landwirtschaftliche Schulen) oder der Tag liegt vor dem Gesetz. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Art des Schulclusters, mit dem die verbundene Schule geführt wird. -/
inductive Cluster where
  /-- Pflichtschul-Cluster (Abs 6). -/
  | pflichtschul
  /-- Cluster mit Pflichtschulen und Bundesschulen (Abs 7). -/
  | mitBundesschulen
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Ist ein Lehrer als Stellvertreter des Schulleiters zu bestellen? `stammschulLehrer` ist die Zahl der Lehrer, für die die Schule
    Stammschule ist (nur für Volksschulen erheblich), `cluster` der Schulcluster, mit dem die Schule verbunden geführt wird. In einem
    Cluster endet die Funktion der Stellvertreter an den verbundenen Schulen (Abs 6 Satz 2, Abs 7); Lesart: dort ist für die einzelne Schule
    keiner zu bestellen (seit 1. September 2018).
    @key 20000562/p3@LTI40041247/abs1 -/
def stellvertreterPflicht (am : Datum) (art : Schulart) (cluster : Option Cluster) (stammschulLehrer : Nat) (staendigerStellvertreterBestellt : Bool) : Bestellpflicht :=
  if Datum.lt am geltungsbeginnGesetz then .nichtGeregelt
  else if art != .landwirtschaftlich && cluster.isSome && !Datum.lt am geltungsbeginnCluster then .nichtAngeordnet
  else
    match art with
    | .landwirtschaftlich => .nichtGeregelt
    | .volksschule =>
      if staendigerStellvertreterBestellt then .nichtAngeordnet
      else if 3 ≤ stammschulLehrer then .angeordnet else .nichtAngeordnet
    | .sonstigePflichtschule | .berufsschule => if staendigerStellvertreterBestellt then .nichtAngeordnet else .angeordnet

/-- Ausgewiesen: Die Grenze bei Volksschulen liegt bei drei Lehrern. -/
example : stellvertreterPflicht ⟨2026, 9, 1⟩ .volksschule none 3 false = .angeordnet ∧
    stellvertreterPflicht ⟨2026, 9, 1⟩ .volksschule none 2 false = .nichtAngeordnet := by decide

/-- Ausgewiesen: Eine Mittelschule mit ständigem Stellvertreter braucht keinen weiteren; eine landwirtschaftliche Schule ist nicht erfasst. -/
example : stellvertreterPflicht ⟨2026, 9, 1⟩ .sonstigePflichtschule none 1 true = .nichtAngeordnet ∧
    stellvertreterPflicht ⟨2026, 9, 1⟩ .landwirtschaftlich none 20 false = .nichtGeregelt ∧
    stellvertreterPflicht ⟨2014, 9, 1⟩ .berufsschule none 5 false = .nichtGeregelt := by decide

/-- Ausgewiesen: Im Cluster wird für die einzelne Volksschule kein Stellvertreter bestellt. -/
example : stellvertreterPflicht ⟨2026, 9, 1⟩ .volksschule (some .pflichtschul) 3 false = .nichtAngeordnet ∧
    stellvertreterPflicht ⟨2026, 9, 1⟩ .volksschule (some .mitBundesschulen) 3 false = .nichtAngeordnet := by decide

/-- § 2 Abs 2 lit b: Darf der Schulleiter (im Schulcluster der Leiter des Clusters, § 2 Abs 3) einen Sonderurlaub von `schultage` Schultagen
    gewähren? Über drei Schultage `nein`; bis drei `offen`, weil die übrigen Voraussetzungen im Dienstrecht stehen. Vor dem 1. Jänner 2015
    `offen`.
    @key 20000562/p2@LTI40041343/abs2/litb -/
def sonderurlaubSchulleiter (am : Datum) (schultage : Nat) : Wertung :=
  if Datum.lt am geltungsbeginnGesetz then .offen else if 3 < schultage then .nein else .offen

/-- Ausgewiesen: Vier Schultage kann der Schulleiter nicht gewähren. -/
example : sonderurlaubSchulleiter ⟨2026, 9, 1⟩ 4 = .nein ∧ sonderurlaubSchulleiter ⟨2026, 9, 1⟩ 3 = .offen := by decide

/-- § 3 Abs 2: Eignung als notwendige Bedingung. Fehlt die persönliche oder die fachliche Eignung, darf nicht bestellt werden (`nein`); sind
    beide festgestellt, bleibt es `offen`, weil Vorschlag und Zuständigkeit (Abs 3) noch dazukommen.
    @key 20000562/p3@LTI40041247/abs2 -/
def stellvertreterEignung (persoenlich fachlich : Wertung) : Wertung :=
  match persoenlich.und fachlich with
  | .nein => .nein
  | _ => .offen

/-- Ausgewiesen: Ein fachlich ungeeigneter Lehrer darf nicht bestellt werden. -/
example : stellvertreterEignung .ja .nein = .nein := rfl

/-- Ausgewiesen: Auch bei voller Eignung gibt die Funktion kein Ja. -/
example : stellvertreterEignung .ja .ja = .offen := rfl

/-- Der rechnerisch letzte Tag einer Vorschlagsfrist von vier Wochen (28 Tage) ab dem Ersuchen. -/
def vierWochenRechnerisch (ersuchen : Datum) : Datum := Datum.plusTage ersuchen 28

/-- Ob die Bestellung ohne Vorschlag vorzunehmen ist (§ 3 Abs 3 Satz 4; gleich gebaut in § 6 Abs 3, § 10 Abs 3, § 20 Abs 4 und § 21
    Abs 3). `eingang` ist der Tag, an dem der Vorschlag eingelangt ist, sonst `none`; ein Eingang
    nach dem Tag `am` zählt an diesem Tag noch nicht. Ist er rechtzeitig da, `nein`; ist er verspätet da oder fehlt er nach
    dem spätesten Ende, `ja`; solange die Frist sicher läuft, `nein`; dazwischen `offen`. Die Funktion prüft nicht, ob ein Vorschlag vor dem
    Ersuchen liegt. Für die Nachbestellung nach vorzeitigem Ende gilt sie nicht: Dort sind die Vorschläge ‚unverzüglich‘ zu erstatten
    (§ 15 Abs 4, § 28 Abs 3), ohne Zahl.
    @key 20000562/p3@LTI40041247/abs3 @key 20000562/p6@LTI40046681/abs3/satz3 @key 20000562/p10@LTI40046680/abs3/satz3
    @key 20000562/p20@LTI40049889/abs4/satz3 @key 20000562/p21@LTI40056164/abs3/satz3 -/
def ohneVorschlag (ersuchen am : Datum) (eingang : Option Datum) : Wertung :=
  if Datum.lt ersuchen geltungsbeginnGesetz || Datum.lt am geltungsbeginnGesetz then .offen
  else
    let rechnerisch := vierWochenRechnerisch ersuchen
    let ende := Fristende.endeAvgOderArt5 rechnerisch
    -- Ein Eingang nach dem Beurteilungstag ist an ihm noch nicht bekannt.
    let roh : Wertung :=
      match eingang.filter (fun e => Datum.le e am) with
      | some e =>
        if Datum.lt e geltungsbeginnGesetz then .offen
        else
          match ende.rechtzeitig e.toTag with
          | .ja => .nein
          | .nein => .ja
          | .offen => .offen
      | none => if ende.spaet < am.toTag then .ja else if am.toTag ≤ ende.frueh then .nein else .offen
    match roh with
    | .ja => if Datum.le ersuchen ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ rechnerisch then .offen else .ja
    | w => w

/-- Ausgewiesen: Ersuchen am 1. Juni 2026. Der 29. Juni 2026 ist ein Montag: Ein Vorschlag an diesem Tag ist rechtzeitig. -/
example : ohneVorschlag ⟨2026, 6, 1⟩ ⟨2026, 7, 6⟩ (some ⟨2026, 6, 29⟩) = .nein := by decide +kernel

/-- Ausgewiesen: Am 29. Juni fehlt der Vorschlag, die Frist läuft noch; am 30. Juni ist ohne Vorschlag zu bestellen. -/
example : ohneVorschlag ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ none = .nein ∧ ohneVorschlag ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ none = .ja := by
  decide +kernel

/-- Ausgewiesen: Ersuchen am Samstag, 4. Juli 2026. Der 28. Tag ist der Samstag, 1. August, die Frist endet erst am Montag, 3. August: An
    diesem Tag ist noch nicht ohne Vorschlag zu bestellen, am 4. August schon. Ein Vorschlag vom 4. August ist verspätet. -/
example : ohneVorschlag ⟨2026, 7, 4⟩ ⟨2026, 8, 3⟩ none = .nein ∧ ohneVorschlag ⟨2026, 7, 4⟩ ⟨2026, 8, 4⟩ none = .ja ∧
    ohneVorschlag ⟨2026, 7, 4⟩ ⟨2026, 8, 10⟩ (some ⟨2026, 8, 4⟩) = .ja := by decide +kernel

/-- Ausgewiesen: Am 15. Juni ist ein erst am 30. Juni einlangender Vorschlag noch nicht bekannt, die Frist läuft. -/
example : ohneVorschlag ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ (some ⟨2026, 6, 30⟩) = .nein := by decide +kernel

/-- Nach dem spätesten Ende der Frist ist ein fehlender Vorschlag sicher verspätet, für Ersuchen ab dem 1. Mai 2020: Jeder Tag danach gibt `ja`. -/
theorem ohneVorschlag_nach_ende (ersuchen am : Datum) (h1 : Datum.lt ersuchen geltungsbeginnGesetz = false)
    (h2 : Datum.lt am geltungsbeginnGesetz = false) (h3 : Datum.le ersuchen ⟨2020, 4, 30⟩ = false)
    (h : (Fristende.endeAvgOderArt5 (vierWochenRechnerisch ersuchen)).spaet < am.toTag) :
    ohneVorschlag ersuchen am none = .ja := by
  unfold ohneVorschlag
  simp [h1, h2, h3, h]

/-- Ausgewiesen: Der Allsatz am 30. Juni 2026. -/
example : ohneVorschlag ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ none = .ja :=
  ohneVorschlag_nach_ende _ _ (by decide) (by decide) (by decide) (by decide +kernel)

/-- Ausgewiesen: Im Frühjahr 2020 gibt es nach Fristablauf nur `offen`; vor dem Gesetz ebenso. -/
example : ohneVorschlag ⟨2020, 3, 16⟩ ⟨2020, 4, 30⟩ none = .offen ∧ ohneVorschlag ⟨2014, 6, 1⟩ ⟨2026, 1, 1⟩ none = .offen := by decide +kernel

/-- § 6 Abs 3, § 10 Abs 3, § 21 Abs 3: Die Landesregierung hat spätestens acht Wochen vor dem Ablauf der Funktionsdauer um den Vorschlag zu
    ersuchen. `ablauf` ist der erste Tag nach der Funktionsdauer, `ersuchen` der Tag des Ersuchens. Zurückgerechnet: bis zum
    57. Tag davor `ja`, nach dem 56. Tag davor `nein`, dazwischen `offen` (Zählweise und freie Tage, Kopf; `Fristfunktion.rueckwaerts`). Vor dem 1. Jänner 2015
    `offen`.
    @key 20000562/p6@LTI40046681/abs3/satz2 @key 20000562/p10@LTI40046680/abs3/satz2
    @key 20000562/p21@LTI40056164/abs3/satz1 -/
def ersuchenRechtzeitig (ablauf ersuchen : Datum) : Wertung :=
  if Datum.lt ersuchen geltungsbeginnGesetz || Datum.lt ablauf geltungsbeginnGesetz then .offen
  else
    let eng := (Fristende.Fristfunktion.rueckwaerts.ende Fristende.argKalender (ablauf.toTag - 57)).rechtzeitig ersuchen.toTag
    let weit := (Fristende.Fristfunktion.rueckwaerts.ende Fristende.argKalender (ablauf.toTag - 56)).rechtzeitig ersuchen.toTag
    if eng = .ja then .ja else if weit = .nein then .nein else .offen

/-- Ausgewiesen: Ablauf der Funktionsdauer am 1. Jänner 2024. Freitag, 3. November 2023, ist rechtzeitig; am 56. Tag davor, Montag,
    6. November, ist es `offen`, am Tag danach zu spät. -/
example : ersuchenRechtzeitig ⟨2024, 1, 1⟩ ⟨2023, 11, 3⟩ = .ja ∧ ersuchenRechtzeitig ⟨2024, 1, 1⟩ ⟨2023, 11, 6⟩ = .offen ∧
    ersuchenRechtzeitig ⟨2024, 1, 1⟩ ⟨2023, 11, 7⟩ = .nein := by
  decide +kernel

/-- Ausgewiesen: Läuft die Funktionsdauer mit Samstag, 30. Dezember 2023 ab (Ablauf am Sonntag, 31.), ist der 56. Tag davor der Sonntag,
    5. November: am Freitag, 3. November, rechtzeitig, am Sonntag offen, am Montag nicht mehr. -/
example : ersuchenRechtzeitig ⟨2023, 12, 31⟩ ⟨2023, 11, 3⟩ = .ja ∧ ersuchenRechtzeitig ⟨2023, 12, 31⟩ ⟨2023, 11, 5⟩ = .offen ∧
    ersuchenRechtzeitig ⟨2023, 12, 31⟩ ⟨2023, 11, 6⟩ = .nein := by decide +kernel

/-- Zuständigkeit für den Bericht über die dienstlichen Leistungen eines Leiters. -/
inductive Berichtsstelle where
  /-- Zuständiger Bediensteter des Bereiches Pädagogischer Dienst der Bildungsdirektion. -/
  | paedagogischerDienst
  /-- Zuständiges Schulaufsichtsorgan. -/
  | schulaufsicht
  /-- Nicht von § 5 (Fassung seit 2019) erfasst. -/
  | nichtGeregelt
  /-- Vor dem 1. Jänner 2019 regelte § 5 die Stelle anders; diese Fassung ist nicht nachgebildet. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Wer Leiter ist. -/
inductive Leitung where
  /-- Leiter einer allgemein bildenden Pflichtschule oder Berufsschule. -/
  | pflichtOderBerufsschule
  /-- Leiter oder Bereichsleiter eines Schulclusters; `imDienstDesLandes` sagt, ob er in einem Dienstverhältnis zum Land Tirol steht. -/
  | cluster (imDienstDesLandes : Bool)
  /-- Leiter einer land- und forstwirtschaftlichen Berufs- oder Fachschule. -/
  | landwirtschaftlich
  deriving DecidableEq, Repr

/-- § 5: Wer erstattet den Bericht über die dienstlichen Leistungen des Leiters?
    @key 20000562/p5@LTI40041344/t1 @key 20000562/p5@LTI40041344/lita @key 20000562/p5@LTI40041344/litb -/
def berichtsstelle (am : Datum) (leitung : Leitung) : Berichtsstelle :=
  if Datum.lt am ⟨2019, 1, 1⟩ then .nichtModelliert
  else
    match leitung with
    | .pflichtOderBerufsschule => .paedagogischerDienst
    | .cluster true => .paedagogischerDienst
    | .cluster false => .nichtGeregelt
    | .landwirtschaftlich => .schulaufsicht

/-- Ausgewiesen: Ein Clusterleiter im Bundesdienst ist nicht erfasst. -/
example : berichtsstelle ⟨2026, 1, 1⟩ (.cluster false) = .nichtGeregelt ∧ berichtsstelle ⟨2026, 1, 1⟩ (.cluster true) = .paedagogischerDienst ∧
    berichtsstelle ⟨2026, 1, 1⟩ .landwirtschaftlich = .schulaufsicht ∧ berichtsstelle ⟨2018, 12, 31⟩ .pflichtOderBerufsschule = .nichtModelliert := by
  decide

/-- § 3 Abs 4: Ist der Stellvertreter seiner Funktion zu entheben? Die drei Gründe (lit a bis c) stehen nebeneinander (‚oder‘).
    @key 20000562/p3@LTI40041247/abs4 -/
def enthebungPflicht (gesundheit eignungFehlt pflichtverletzungGrob : Wertung) : Wertung :=
  (gesundheit.oder eignungFehlt).oder pflichtverletzungGrob

/-- Ausgewiesen: Ein feststehender Grund genügt, die anderen dürfen offen sein. -/
example : enthebungPflicht .offen .ja .offen = .ja := rfl

/-- Ausgewiesen: Nur wenn alle drei Gründe ausscheiden, ist nicht zu entheben. -/
example : enthebungPflicht .nein .nein .nein = .nein ∧ enthebungPflicht .nein .offen .nein = .offen := ⟨rfl, rfl⟩

/-- § 3 Abs 6 Satz 2 und Abs 7: Endet mit der Errichtung des Schulclusters (am `errichtet`) die Funktion des Stellvertreters an einer im Abs 1
    genannten verbundenen Schule (außer im Pflichtschul-Cluster die neue Clusterstellvertretung selbst)? Beide Cluster-Arten sagen dasselbe,
    die Art ist deshalb keine Eingabe. Vor dem 1. September 2018 gibt es die Regel nicht (`none`).
    @key 20000562/p3@LTI40041247/abs6/satz2 @key 20000562/p3@LTI40041247/abs7 -/
def stellvertreterEndetClusterbedingt (errichtet am : Datum) : Option Bool :=
  if Datum.lt errichtet geltungsbeginnCluster then none
  else some (Datum.le errichtet am)

/-- Ausgewiesen (entfaltet die Definition): Ab der Errichtung endet die Funktion (Abs 6 und 7). -/
theorem cluster_endet (errichtet am : Datum) (h : Datum.lt errichtet geltungsbeginnCluster = false) (h' : Datum.le errichtet am = true) :
    stellvertreterEndetClusterbedingt errichtet am = some true := by
  unfold stellvertreterEndetClusterbedingt
  simp [h, h']

/-- Ausgewiesen: Errichtet am 1. September 2024; am Vortag besteht die Funktion noch, ab dem Tag endet sie. -/
example : stellvertreterEndetClusterbedingt ⟨2024, 9, 1⟩ ⟨2024, 8, 31⟩ = some false ∧
    stellvertreterEndetClusterbedingt ⟨2024, 9, 1⟩ ⟨2024, 9, 1⟩ = some true ∧
    stellvertreterEndetClusterbedingt ⟨2018, 8, 31⟩ ⟨2019, 1, 1⟩ = none := by decide

/-- Ausgewiesen: Der Allsatz einen Tag später. -/
example : stellvertreterEndetClusterbedingt ⟨2024, 9, 1⟩ ⟨2024, 9, 2⟩ = some true := cluster_endet _ _ (by decide) (by decide)

/-- § 3 Abs 6 Satz 1: Im Pflichtschul-Cluster ist ein Stellvertreter des Clusterleiters zu bestellen, und er muss Lehrer der Schule sein, an
    der die Cluster-Leitung eingerichtet ist (`vonLeitungsschule`). Ohne Pflichtschul-Cluster ordnet Abs 6 nichts an (`none`).
    @key 20000562/p3@LTI40041247/abs6/satz1 -/
def clusterStellvertreterZulaessig (c : Cluster) (errichtet : Datum) (vonLeitungsschule : Bool) : Option Wertung :=
  if Datum.lt errichtet geltungsbeginnCluster then none
  else
    match c with
    | .pflichtschul => some (if vonLeitungsschule then .offen else .nein)
    | .mitBundesschulen => none

/-- Ausgewiesen: Ein Lehrer einer anderen verbundenen Schule kann nicht Stellvertreter des Clusterleiters sein. -/
example : clusterStellvertreterZulaessig .pflichtschul ⟨2024, 9, 1⟩ false = some .nein ∧
    clusterStellvertreterZulaessig .pflichtschul ⟨2024, 9, 1⟩ true = some .offen ∧
    clusterStellvertreterZulaessig .mitBundesschulen ⟨2024, 9, 1⟩ true = none := by decide

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 20000562/p2@LTI40041343/abs1: Zuständigkeit der Bildungsdirektion, soweit nichts anderes bestimmt ist.
@nicht-modelliert 20000562/p2@LTI40041343/abs2/satz1: Einleitung der Aufzählung; lit b steht in `sonderurlaubSchulleiter`.
@nicht-modelliert 20000562/p2@LTI40041343/abs2/lita: Entgegennahme von Mitteilungen und Eingaben.
@nicht-modelliert 20000562/p2@LTI40041343/abs2/litc: Urlaubseinteilung an land- und forstwirtschaftlichen Schulen.
@nicht-modelliert 20000562/p2@LTI40041343/abs3: Der Clusterleiter tritt an die Stelle des Schulleiters; im Docstring von `sonderurlaubSchulleiter` genannt.
@nicht-modelliert 20000562/p3@LTI40041247/abs5: Die Vertretung im Verhinderungsfall folgt ‚den allgemeinen dienstrechtlichen Vorschriften‘.
@nicht-modelliert 20000562/p3@LTI40041247/abs6/satz3-4: Verweis auf Abs 1 bis 4 und, für die Verhinderung, auf Abs 5.
@nicht-modelliert 20000562/p6@LTI40046681/abs1-2: Einrichtung und Zusammensetzung der Leistungsfeststellungskommission.
@nicht-modelliert 20000562/p6@LTI40046681/abs3/satz1: Wer bestellt und wer vorschlägt; die Fristen stehen in den Sätzen 2 und 3.
@nicht-modelliert 20000562/p6@LTI40046681/abs3/satz4: Entsendung durch die Bildungsdirektion.
@nicht-modelliert 20000562/p6@LTI40046681/abs4-9: Ersatzmitglieder, Zahl und Besetzung der Senate, Vertretung des Berichterstatters, Geschäftsverteilung.
@nicht-modelliert 20000562/p10@LTI40046680/abs1-2: Einrichtung und Zusammensetzung der Disziplinarkommission.
@nicht-modelliert 20000562/p10@LTI40046680/abs3/satz1: Wer bestellt und wer vorschlägt; die Fristen stehen in den Sätzen 2 und 3.
@nicht-modelliert 20000562/p10@LTI40046680/abs3/satz4: Entsendung durch die Bildungsdirektion.
@nicht-modelliert 20000562/p10@LTI40046680/abs4-8: Ersatzmitglieder, Vertretung, Senate und ihre Zuständigkeit nach der Verwendung; die Senate selbst stehen in `TirLDHG.Kommissionen` nur mit ihrer Beschlussfähigkeit.
-/

end AustrianLawLean.TirLDHG
