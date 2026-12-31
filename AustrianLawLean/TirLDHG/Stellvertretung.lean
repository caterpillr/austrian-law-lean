import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Lehrer-Diensthoheitsgesetz 2014: Stellvertreter des Schulleiters, Vorschlagsfristen, Berichte über Leiter

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Lehrer-Diensthoheitsgesetz 2014, Tiroler (Gesetzesnummer 20000562), geltende Fassung am 30. Dezember 2026 (Text aus dem
Zwischenspeicher des Projekts). § 3 `LTI40041247` (seit 1. 9. 2018), § 5 `LTI40041344` (seit 1. 1. 2019), § 6 `LTI40046681` (seit
1. 1. 2022), § 10 `LTI40046680` (seit 23. 11. 2021).

## Geltungsbeginn

* **§ 3:** Die Abs 1 bis 5 sind in der Fassung 1. 1. 2015 bis 31. 8. 2018 (`LTI40036428`, gelesen) wortgleich. Die Abs 6 und 7 über
  Schulcluster fehlen dort: Sie gelten seit 1. September 2018. Vor dem 1. Jänner 2015 (Inkrafttreten des Gesetzes, § 37) ist nichts abgeglichen.
* **§ 5:** Die Fassung bis 31. 12. 2018 (`LTI40041248`) nennt statt der Bildungsdirektion den Schulaufsichtsdienst beim Amt des
  Landesschulrates; die Funktion gibt davor `nichtGeregelt` aus.
* **§ 6 Abs 3, § 10 Abs 3:** Die Vorschlagsfristen (acht und vier Wochen) sind nur in der geltenden Fassung gelesen; die Fristfunktionen
  darunter nehmen keinen Tag des Gesetzes an, sondern rechnen allein die Fristen.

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
  diese Fristen nicht. Gerechnet wird mit beiden Regeln (`Grundlagen.Fristende.endeAvgOderArt5`), dazwischen `offen`.
* **Lesart Beginn:** Die vier Wochen laufen ab dem Tag des Ersuchens, der letzte Tag ist der 28. Tag danach.
* **Lesart Vorfrist (acht Wochen):** Die Frist läuft rückwärts vom Ablauf der Funktionsdauer und rückt nie auf den nächsten Werktag: bis zum
  vorangehenden Werktag `ja`, nach dem 56. Tag davor `nein`, dazwischen `offen`.
* **Lesart Frühjahr 2020:** Ob die COVID-19-Gesetze die vierwöchige Vorschlagsfrist hemmten oder unterbrachen, ist nicht geprüft: Für Fristen,
  die in die Zeit vom 22. März bis 30. April 2020 reichen, gibt `ohneVorschlag` statt `ja` nur `offen`.
* **Lesart Volksschule mit zwei Lehrern:** Abs 1 nennt für Volksschulen ‚mindestens drei Lehrer‘. Für Volksschulen mit weniger Lehrern ordnet
  Abs 1 keine Bestellung an (`nichtAngeordnet`); ob eine Bestellung trotzdem zulässig ist, sagt er nicht.

## Befunde

* **Die Bestellung ohne Vorschlag beginnt erst nach dem spätesten Ende der Frist.** Wann am Wochenende Schluss ist, bleibt offen; danach ist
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
* **§ 1, § 2 (Begriffe, Dienstbehörden), § 4:** Zuständigkeiten ohne eigene Rechnung.
-/

-- Modultabelle: § 3, § 5, § 6 Abs 3, § 10 Abs 3 Lehrer-Diensthoheitsgesetz 2014 (Tirol): Stellvertretung des Schulleiters, Vorschlagsfristen | `ohneVorschlag_nach_ende`, `cluster_endet`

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

/-- § 3 Abs 1: Ist ein Lehrer als Stellvertreter des Schulleiters zu bestellen? `stammschulLehrer` ist die Zahl der Lehrer, für die die Schule
    Stammschule ist (nur für Volksschulen erheblich).
    @key 20000562/p3@LTI40041247/abs1 -/
def stellvertreterPflicht (am : Datum) (art : Schulart) (stammschulLehrer : Nat) (staendigerStellvertreterBestellt : Bool) : Bestellpflicht :=
  if Datum.lt am geltungsbeginnGesetz then .nichtGeregelt
  else
    match art with
    | .landwirtschaftlich => .nichtGeregelt
    | .volksschule =>
      if staendigerStellvertreterBestellt then .nichtAngeordnet
      else if 3 ≤ stammschulLehrer then .angeordnet else .nichtAngeordnet
    | .sonstigePflichtschule | .berufsschule => if staendigerStellvertreterBestellt then .nichtAngeordnet else .angeordnet

/-- Ausgewiesen: Die Grenze bei Volksschulen liegt bei drei Lehrern. -/
example : stellvertreterPflicht ⟨2026, 9, 1⟩ .volksschule 3 false = .angeordnet ∧
    stellvertreterPflicht ⟨2026, 9, 1⟩ .volksschule 2 false = .nichtAngeordnet := by decide

/-- Ausgewiesen: Eine Mittelschule mit ständigem Stellvertreter braucht keinen weiteren; eine landwirtschaftliche Schule ist nicht erfasst. -/
example : stellvertreterPflicht ⟨2026, 9, 1⟩ .sonstigePflichtschule 1 true = .nichtAngeordnet ∧
    stellvertreterPflicht ⟨2026, 9, 1⟩ .landwirtschaftlich 20 false = .nichtGeregelt ∧
    stellvertreterPflicht ⟨2014, 9, 1⟩ .berufsschule 5 false = .nichtGeregelt := by decide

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
    Abs 3). `eingang` ist der Tag, an dem der Vorschlag eingelangt ist, sonst `none`. Ist er rechtzeitig da, `nein`; ist er verspätet da oder fehlt er nach
    dem spätesten Ende, `ja`; solange die Frist sicher läuft, `nein`; dazwischen `offen`. Die Funktion prüft nicht, ob ein Vorschlag vor dem
    Ersuchen liegt.
    @key 20000562/p3@LTI40041247/abs3 @key 20000562/p6@LTI40046681/abs3/satz3 @key 20000562/p10@LTI40046680/abs3/satz3
    @key 20000562/p20@LTI40049889/abs4/satz3 @key 20000562/p21@LTI40056164/abs3/satz3 -/
def ohneVorschlag (ersuchen am : Datum) (eingang : Option Datum) : Wertung :=
  if Datum.lt ersuchen geltungsbeginnGesetz || Datum.lt am geltungsbeginnGesetz then .offen
  else
    let rechnerisch := vierWochenRechnerisch ersuchen
    let ende := Fristende.endeAvgOderArt5 rechnerisch
    let roh : Wertung :=
      match eingang with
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
    ersuchen. `ablauf` ist der erste Tag nach der Funktionsdauer, `ersuchen` der Tag des Ersuchens. Die Frist ist zurückgerechnet: bis zum
    vorangehenden Werktag `ja`, nach dem 56. Tag davor `nein`, dazwischen `offen` (`Fristfunktion.rueckwaerts`). Vor dem 1. Jänner 2015
    `offen`.
    @key 20000562/p6@LTI40046681/abs3/satz2 @key 20000562/p10@LTI40046680/abs3/satz2
    @key 20000562/p21@LTI40056164/abs3/satz1 -/
def ersuchenRechtzeitig (ablauf ersuchen : Datum) : Wertung :=
  if Datum.lt ersuchen geltungsbeginnGesetz || Datum.lt ablauf geltungsbeginnGesetz then .offen
  else (Fristende.Fristfunktion.rueckwaerts.ende Fristende.argKalender (ablauf.toTag - 56)).rechtzeitig ersuchen.toTag

/-- Ausgewiesen: Ablauf der Funktionsdauer am 1. Jänner 2024. Der 56. Tag davor ist der 6. November 2023, ein Montag: An ihm rechtzeitig, am
    Tag danach nicht mehr. -/
example : ersuchenRechtzeitig ⟨2024, 1, 1⟩ ⟨2023, 11, 6⟩ = .ja ∧ ersuchenRechtzeitig ⟨2024, 1, 1⟩ ⟨2023, 11, 7⟩ = .nein := by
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
  if Datum.lt am ⟨2019, 1, 1⟩ then .nichtGeregelt
  else
    match leitung with
    | .pflichtOderBerufsschule => .paedagogischerDienst
    | .cluster true => .paedagogischerDienst
    | .cluster false => .nichtGeregelt
    | .landwirtschaftlich => .schulaufsicht

/-- Ausgewiesen: Ein Clusterleiter im Bundesdienst ist nicht erfasst. -/
example : berichtsstelle ⟨2026, 1, 1⟩ (.cluster false) = .nichtGeregelt ∧ berichtsstelle ⟨2026, 1, 1⟩ (.cluster true) = .paedagogischerDienst ∧
    berichtsstelle ⟨2026, 1, 1⟩ .landwirtschaftlich = .schulaufsicht ∧ berichtsstelle ⟨2018, 12, 31⟩ .pflichtOderBerufsschule = .nichtGeregelt := by
  decide

/-- § 3 Abs 4: Ist der Stellvertreter seiner Funktion zu entheben? Die drei Gründe (lit a bis c) stehen nebeneinander (‚oder‘).
    @key 20000562/p3@LTI40041247/abs4 -/
def enthebungPflicht (gesundheit eignungFehlt pflichtverletzungGrob : Wertung) : Wertung :=
  (gesundheit.oder eignungFehlt).oder pflichtverletzungGrob

/-- Ausgewiesen: Ein feststehender Grund genügt, die anderen dürfen offen sein. -/
example : enthebungPflicht .offen .ja .offen = .ja := rfl

/-- Ausgewiesen: Nur wenn alle drei Gründe ausscheiden, ist nicht zu entheben. -/
example : enthebungPflicht .nein .nein .nein = .nein ∧ enthebungPflicht .nein .offen .nein = .offen := ⟨rfl, rfl⟩

/-- Art des Schulclusters, mit dem die verbundene Schule geführt wird. -/
inductive Cluster where
  /-- Pflichtschul-Cluster (Abs 6). -/
  | pflichtschul
  /-- Cluster mit Pflichtschulen und Bundesschulen (Abs 7). -/
  | mitBundesschulen
  deriving DecidableEq, Repr

/-- § 3 Abs 6 Satz 2 und Abs 7: Endet mit der Errichtung des Schulclusters (am `errichtet`) die Funktion des Stellvertreters an einer im Abs 1
    genannten verbundenen Schule (außer im Pflichtschul-Cluster die neue Clusterstellvertretung selbst)? Beide Cluster-Arten sagen dasselbe,
    die Art ist deshalb keine Eingabe. Vor dem 1. September 2018 gibt es die Regel nicht (`none`).
    @key 20000562/p3@LTI40041247/abs6/satz2 @key 20000562/p3@LTI40041247/abs7 -/
def stellvertreterEndetClusterbedingt (errichtet am : Datum) : Option Bool :=
  if Datum.lt errichtet geltungsbeginnCluster then none
  else some (Datum.le errichtet am)

/-- Ab der Errichtung endet die Funktion (Abs 6 und 7). -/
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
