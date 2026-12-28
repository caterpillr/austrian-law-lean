import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Bemessungsgrundlage des Krankengeldes (§ 125 ASVG)

Fassung: RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. Allgemeines Sozialversicherungsgesetz
(ASVG, Gesetzesnummer 10008147) § 125 (`NOR40190884`), § 44 (`NOR40272322`, nur Abs 1 Satz 1 und
Abs 2), § 45 (`NOR12113450`, Höchstbeitragsgrundlage), § 108 (`NOR40248131`); dazu die Satzung der
Österreichischen Gesundheitskasse 2025 (Amtliche Verlautbarung der österreichischen Sozialversicherung
Nr. 68/2025, Freigabe zur Abfrage 19. Dezember 2025) § 21 und ihre 2. Änderung (Nr. 15/2026, Freigabe zur
Abfrage 27. Februar 2026).

Zitate:
* **§ 125 Abs 1 ASVG:** „Bemessungsgrundlage für das Krankengeld ist der für die Beitragsermittlung
  heranzuziehende und auf einen Kalendertag entfallende Arbeitsverdienst, der dem/der Versicherten in
  jenem Beitragszeitraum (§ 44 Abs. 2) gebührte, der dem Ende des vollen Entgeltanspruches
  voranging; bei freien Dienstnehmern/Dienstnehmerinnen ist die Bemessungsgrundlage aus dem
  Durchschnitt der drei letzten Beitragszeiträume zu bilden. Liegen solche Beitragszeiträume nicht
  vor, so ist der laufende Beitragszeitraum maßgebend. Lohn- und Gehaltserhöhungen auf Grund von
  Normen kollektiver Rechtsgestaltung sind zu berücksichtigen.“
* **§ 125 Abs 1a ASVG:** „Abweichend von Abs. 1 ist bei Personen, bei denen unmittelbar nach dem Ende
  der Wiedereingliederungsteilzeit nach § 13a AVRAG ein Versicherungsfall der Arbeitsunfähigkeit
  infolge Krankheit eintritt oder dieser weiterhin vorliegt, ab diesem Zeitpunkt als
  Bemessungsgrundlage für das Krankengeld die Summe aus dem nach § 13a Abs. 6 AVRAG aliquot
  zustehenden Entgelt und dem nach § 143d Abs. 3 bezogenen Wiedereingliederungsgeld heranzuziehen.“
* **§ 125 Abs 1b ASVG:** „In jenen Fällen, in denen ein Versicherungsfall der Arbeitsunfähigkeit
  infolge Krankheit nicht unmittelbar nach dem Ende der Wiedereingliederungsteilzeit eintritt, ist
  der laufende Beitragszeitraum maßgebend, solange noch kein ganzer Beitragsmonat erworben wurde.“
* **§ 125 Abs 3 ASVG:** „Die Sonderzahlungen nach § 49 Abs. 2 sind bei der Bemessung der Barleistungen
  der Krankenversicherung in der Weise zu berücksichtigen, daß die Bemessungsgrundlage nach Abs. 1 und
  2 um einen durch die Satzung des Versicherungsträgers allgemein festzusetzenden Hundertsatz erhöht
  wird; der Hundertsatz kann einheitlich oder gesondert für bestimmte Gruppen von Versicherten unter
  Bedachtnahme auf den Durchschnittswert der für die Beitragsbemessung heranzuziehenden
  Sonderzahlungen (§ 54 Abs. 1) festgesetzt werden.“
* **§ 44 Abs 2 ASVG:** „Beitragszeitraum ist der Kalendermonat, der einheitlich mit 30 Tagen
  anzunehmen ist.“
* **§ 45 Abs 1 Satz 1 und 2 ASVG:** „Die allgemeine Beitragsgrundlage, die im Durchschnitt des
  Beitragszeitraumes oder des Teiles des Beitragszeitraumes, in dem Beitragspflicht bestanden hat, auf
  den Kalendertag entfällt, darf die Höchstbeitragsgrundlage nicht überschreiten. Als
  Höchstbeitragsgrundlage gilt der gemäß § 108 Abs. 1 und 3 festgestellte Betrag.“

* **§ 21 Abs 2 Satzung ÖGK 2025 (avsv Nr. 68/2025):** „Der Zuschlag zur Bemessungsgrundlage nach § 125
  Abs. 3 ASVG für die in einem Kalenderjahr gebührenden Sonderzahlungen beträgt 17 %. Der Zuschlag darf ein
  Sechstel der Höchstbeitragsgrundlage (§ 45 Abs. 1 ASVG) nicht übersteigen.“
* **2. Änderung der Satzung ÖGK 2025 (avsv Nr. 15/2026), Z 2:** „In § 21 Abs. 2 wird der Ausdruck „17 %“ durch
  den Ausdruck „ein Sechstel“ ersetzt.“ **§ 55 Abs 2 (Inkrafttreten):** „§ 21 und § 29 Abs. 4 in der Fassung
  der 2. Änderung sind auf neu eintretende Versicherungsfälle der Arbeitsunfähigkeit infolge Krankheit ab
  1. März 2026 anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0 (Gesetz und Amtliche
Verlautbarungen).

## Rechtsprechung

Abgefragt am 6. Dezember 2026: OGH (Justiz) zu ASVG § 125 (6 Treffer, alle gelesen), VwGH zu § 125
(0 Treffer). Die Rechtssätze wurden im RIS im Wortlaut gelesen.
* **OGH RS0134938** (10ObS25/24k, 10ObS74/24s): »Der nach § 125 Abs 1 Satz 1 ASVG heranzuziehende
  Beitragszeitraum (der gemäß § 44 Abs 2 ASVG mit 30 Tagen anzunehmende Kalendermonat) ist auch dann
  der unmittelbar dem Ende des vollen Entgeltanspruchs vorangegangene Kalendermonat, wenn in diesem
  Monat zwar mindestens an einem, aber nicht an allen Tagen Anspruch auf volle Entgelt(fort)zahlung
  bestand.« Das Modell nimmt den Monatsverdienst als Eingabe (`basisMonat`).
* **OGH RS0135219** (10ObS95/24d u. a.): »Fehlt es insoweit an einem auszugleichenden
  Einkommensausfall des Versicherten, als diesem – aufgrund kollektivvertraglicher oder
  einzelvertraglicher Regelung – ausnahmsweise auch noch im Zeitraum des Krankengeldbezugs ein
  Anspruch auf ungeschmälerte Fortzahlung der Sonderzahlungen gegenüber seinem Arbeitgeber zukommt, so
  haben Sonderzahlungen bei der Ermittlung der Bemessungsgrundlage des Krankengeldes nach § 125 ASVG
  überhaupt außer Betracht zu bleiben. § 125 Abs 3 ASVG ist insoweit teleologisch zu reduzieren und
  gelangt diesfalls nicht zur Anwendung.« (siehe Spannungen)
* **OGH RS0134864** (10ObS36/24b, zum Rehabilitationsgeld): »Eine kollektivvertragliche Lohnerhöhung
  ist beim Rehabilitationsgeld (§ 143a ASVG) gemäß § 125 Abs 1 letzter Satz ASVG nur dann zu
  berücksichtigen, wenn sie im Bemessungszeitraum - nicht jedoch während des laufenden Bezugs -
  eintritt.« Das Modell rechnet keine Lohnerhöhungen (Eingabe ist der Verdienst, der im
  Bemessungszeitraum nach Berücksichtigung der Erhöhung gebührte).
* **OGH 10ObS25/24k** (Entscheidungstext, Rz 29; im RIS im Volltext gelesen) zitiert die Materialien zur
  60. ASVG-Novelle (ErläutRV 1183 BlgNR 21. GP 24): Der Ausdruck „für die Beitragsermittlung heranzuziehende
  und auf einen Kalendertag entfallende Arbeitsverdienst“ stelle klar, „dass der Arbeitsverdienst nur so
  weit für die Bemessung des Krankengeldes heranzuziehen ist, als er beitragsrelevant ist (Begrenzung mit der
  Höchstbeitragsgrundlage)“. Dieselben Erläuterungen (Zu Z 20, § 125 Abs 1) habe ich beim Parlament im
  Volltext gelesen. Das belegt die Kappung bei der Höchstbeitragsgrundlage.
* Weitere Treffer (RS0050754 zu § 41 AlVG, RS0013298 zum Übergangsrecht bei Gesetzesänderung,
  RS0070964 zu § 14 Abs 4 MSchG) betreffen andere Fragen und sind nicht modelliert.

## Spannungen

### Sonderzahlungen zählen bei fortgezahlten Sonderzahlungen nicht zur Bemessungsgrundlage des Krankengeldes
**Art:** Höchstgericht

**Wortlaut:** § 125 Abs 3 ASVG: „Die Sonderzahlungen nach § 49 Abs. 2 sind bei der Bemessung der
Barleistungen der Krankenversicherung in der Weise zu berücksichtigen, daß die Bemessungsgrundlage nach
Abs. 1 und 2 um einen durch die Satzung des Versicherungsträgers allgemein festzusetzenden Hundertsatz
erhöht wird;“ (`NOR40190884`)

**Rechtsprechung:** OGH RS0135219 (10ObS95/24d u. a.): „§ 125 Abs 3 ASVG ist insoweit teleologisch zu
reduzieren und gelangt diesfalls nicht zur Anwendung.“, nämlich wenn dem Versicherten ein Anspruch auf
ungeschmälerte Fortzahlung der Sonderzahlungen gegenüber dem Arbeitgeber zukommt.

**Modell:** Der Zuschlag nach dem Wortlaut ist `bemessungWortlaut`; nach der Rechtsprechung entfällt er
bei fortgezahlten Sonderzahlungen (`bemessung` mit `sonderzahlungFortgezahlt = true`). Das Modell folgt
der Rechtsprechung. Der Unterschied: `wortlaut_ne_rechtsprechung`.

## Befunde

* **Die Höchstbeitragsgrundlage begrenzt auch das Krankengeld (`ueber_hoechstgrundlage_gleich`):** Als
  „für die Beitragsermittlung heranzuziehende“ Arbeitsverdienst (§ 125 Abs 1) zählt höchstens die
  Höchstbeitragsgrundlage (2026: 231 Euro je Tag, § 45 Abs 1, § 108 Abs 3). Wer mehr verdient, bekommt
  daraus kein höheres Krankengeld. Das belegen die Materialien (ErläutRV 1183 BlgNR 21. GP 24: „Begrenzung
  mit der Höchstbeitragsgrundlage“, zitiert in OGH 10ObS25/24k Rz 29). Das höchste Krankengeld ohne Satzungs-
  zuschlag beträgt daher 60 Prozent von 231 Euro, das sind 138,60 Euro je Kalendertag
  (`hoechstes_krankengeld_2026`).
* **Der Monat vor dem Ende des vollen Entgelts zählt (`dn_nimmt_letzten_monat`):** Spätere Monate
  zählen für die Bemessungsgrundlage nicht, auch nicht, wenn das Entgelt später stieg. Fehlt ein
  solcher Monat, gilt der laufende Beitragszeitraum (`ohne_vorzeitraum_laufender`).
* **Freie Dienstnehmer (`frei_gleiche_monate_wie_dn`):** Sind die drei letzten Monate gleich, ist das
  Ergebnis dasselbe wie beim Dienstnehmer; sonst der Durchschnitt (`frei_durchschnitt_beispiel`).
* **Sonderzahlungen (`rechtsprechung_le_wortlaut`, `wortlaut_ne_rechtsprechung`):** Der Zuschlag nach
  Abs 3 macht die Bemessungsgrundlage nie kleiner (`zuschlag_nie_kleiner`); bei fortgezahlten
  Sonderzahlungen entfällt er nach der Rechtsprechung.
* **Der Satzungszuschlag ist gedeckelt (`zuschlag_hoechstens_sechstel`, `zuschlag_gedeckelt`):** Die Satzung
  der ÖGK setzt den Zuschlag auf 17 Prozent (bis 28. Februar 2026) und für neu eintretende Versicherungsfälle
  ab 1. März 2026 auf „ein Sechstel“ der Bemessungsgrundlage, und er darf „ein Sechstel der
  Höchstbeitragsgrundlage“ nicht übersteigen. Wer an der Höchstgrundlage liegt (231 Euro je Tag), bekommt
  daher höchstens 38,50 Euro Zuschlag, nicht 39,27 Euro (17 Prozent).
* **Anschluss an `ASVG/Krankengeld`:** Der Tagessatz des Krankengeldes ist 50 Prozent der
  Bemessungsgrundlage, ab dem 43. Tag 60 Prozent (`tagessatz_aus_verdienst`); bei 2 400 Euro
  Monatsverdienst (80 Euro je Tag) sind es 40 Euro und 48 Euro (`bernd_monatsverdienst`). `ASVG/Krankengeld`
  nimmt die Bemessungsgrundlage weiter als Eingabe (`Versicherter.bemessungsgrundlage`); wer sie
  berechnen will, ruft `bemessung` auf und gibt das Ergebnis dort ein (Querverweis in
  `ASVG/Krankengeld`).

**Annahmen:** (1) Geld in Cent; der Arbeitsverdienst eines Beitragszeitraums ist auf Cent gerundet
(§ 44 Abs 1). Der Kalendertagswert ist Monatsverdienst durch 30, abgerundet; das Gesetz regelt die
Rundung des Tageswerts nicht. (2) Die Kappung bei der Höchstbeitragsgrundlage wirkt je Monat
(30 Tage mal Höchstbeitragsgrundlage) vor dem Durchschnitt und vor dem Sonderzahlungszuschlag (Annahme zur
Reihenfolge). (3) Der Zuschlag nach Abs 3 folgt der Satzung der ÖGK (Satz als Bruch, `Satz`; abgerundet);
andere Träger haben eigene Satzungen, die nicht gelesen wurden. Die Obergrenze „ein Sechstel der
Höchstbeitragsgrundlage“ rechnet das Modell mit der Höchstbeitragsgrundlage je Kalendertag, weil die
Bemessungsgrundlage ein Tageswert ist (Annahme; die Satzung sagt es nicht); ein Sechstel von
Höchstbeitragsgrundlage 231 Euro sind 38,50 Euro. „Ein Sechstel“ seit 1. März 2026 bezieht sich auf die
Bemessungsgrundlage (Annahme). Die 2. Änderung gilt für neu eintretende Versicherungsfälle ab 1. März 2026;
den Zeitpunkt des Versicherungsfalls wählt der Aufrufer über `Satz`. (4) Beim freien Dienstnehmer werden bei weniger als
drei vorhandenen Beitragszeiträumen die vorhandenen gemittelt (Annahme; „solche Beitragszeiträume“
lässt das offen).

## Nicht modelliert

* Fehlt ein abgeschlossener Beitragszeitraum, gilt nach Abs 1 Satz 2 der laufende; `basisMonat` rechnet ihn mit dem Feld `laufend`.
* Satzungsregelungen nach Abs 2 (anderer Beitragszeitraum bei bestimmten Gruppen, z. B. geringfügig
  Beschäftigte nach § 21 Abs 1 Satzung ÖGK) und die Satzungen der anderen Träger, Lohn- und Gehaltserhöhungen nach Abs 1 letzter Satz
  (Eingabe), Rehabilitationsgeld (§ 143a), Wochengeld (§ 162; AP 92).
* Was zum Arbeitsverdienst gehört (§§ 44, 49), Selbstversicherte (§ 141 Abs 5), Erhöhung für
  Angehörige (§ 141 Abs 3 und 4), Wiedereingliederungsgeld im Einzelnen (nur die Summe nach Abs 1a).
* Übergangsrecht bei Gesetzesänderung (RS0013298: für die Höhe gilt ab der Änderung neues Recht).

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p125/abs1/satz3: Kollektive Lohnerhöhungen stecken im eingegebenen Verdienst.
* @nicht-modelliert 10008147/p125/abs2: Ermächtigung an die Satzung zu anderen Beitragszeiträumen.
* @nicht-modelliert 10008147/p125/abs3/satz2: Anmerkung der RIS-Redaktion (Abs 4 und 5 aufgehoben), kein Gesetzestext.
-/

-- Modultabelle: § 125 ASVG, § 44 Abs 2, § 45 Abs 1, OGH RS0134938, RS0135219 (Spannung: Sonderzahlungen), Satzung ÖGK § 21 Abs 2 | `ueber_hoechstgrundlage_gleich`, `tagessatz_le_60_prozent_hbg`, `hoechstes_krankengeld_2026`, `rechtsprechung_le_wortlaut`, `wortlaut_ne_rechtsprechung`, `zuschlag_gedeckelt`

namespace AustrianLawLean.ASVG.BemessungKrankengeld

open AustrianLawLean.ASVG

/-- Art des Versicherten für § 125 Abs 1: Dienstnehmer (letzter Beitragszeitraum) oder freier
    Dienstnehmer (Durchschnitt der drei letzten Beitragszeiträume). -/
inductive Art where
  | dienstnehmer
  | freierDienstnehmer
  deriving DecidableEq, Repr

/-- Der Verdienst eines Beitragszeitraums (Kalendermonat zu 30 Tagen, § 44 Abs 2), begrenzt durch
    die Höchstbeitragsgrundlage (§ 45 Abs 1): höchstens `30 * hbgTag`. In Cent. -/
def monatGekappt (hbgTag verdienst : Nat) : Nat := min verdienst (30 * hbgTag)

/-- § 125 Abs 1: der maßgebliche Monatsverdienst. Dienstnehmer: der Beitragszeitraum, der dem Ende
    des vollen Entgeltanspruchs voranging (`vorher`, jüngster Monat zuerst); fehlt er, der laufende
    Beitragszeitraum. Freie Dienstnehmer: Durchschnitt der drei letzten Beitragszeiträume
    (abgerundet; bei weniger als drei vorhandenen der vorhandenen). Jeder Monat ist bei der
    Höchstbeitragsgrundlage gekappt.
    @key 10008147/p125/abs1/satz2 -/
def basisMonat (hbgTag : Nat) (art : Art) (vorher : List Nat) (laufend : Nat) : Nat :=
  match art with
  | .dienstnehmer =>
      match vorher with
      | m :: _ => monatGekappt hbgTag m
      | [] => monatGekappt hbgTag laufend
  | .freierDienstnehmer =>
      match vorher.take 3 with
      | [] => monatGekappt hbgTag laufend
      | ms => ((ms.map (monatGekappt hbgTag)).foldl (· + ·) 0) / ms.length

/-- Bemessungsgrundlage je Kalendertag in Cent (§ 125 Abs 1): Monatsverdienst durch 30, abgerundet. -/
def bglTag (monat : Nat) : Nat := monat / 30

/-- Der Zuschlagssatz der Satzung für Sonderzahlungen als Bruch (§ 125 Abs 3 ASVG, § 21 Abs 2 Satzung ÖGK). -/
structure Satz where
  zaehler : Nat
  nenner : Nat
  deriving DecidableEq, Repr

/-- Satzung ÖGK 2025 bis 28. Februar 2026 (und für Versicherungsfälle davor): 17 %. -/
def satzBisFebruar2026 : Satz := ⟨17, 100⟩

/-- 2. Änderung der Satzung ÖGK 2025, für neu eintretende Versicherungsfälle ab 1. März 2026: „ein
    Sechstel“. -/
def satzAbMaerz2026 : Satz := ⟨1, 6⟩

/-- § 125 Abs 3 mit § 21 Abs 2 Satzung ÖGK: Erhöhung um den Satz (abgerundet), der Zuschlag höchstens ein
    Sechstel der täglichen Höchstbeitragsgrundlage `hbgTag` (abgerundet).
    @key 10008147/p125/abs3/satz1 -/
def mitZuschlag (hbgTag bgl : Nat) (satz : Satz) : Nat :=
  bgl + min (bgl * satz.zaehler / satz.nenner) (hbgTag / 6)

/-- Bemessungsgrundlage nach dem Wortlaut des § 125 Abs 1 und 3: Kalendertagswert mit Zuschlag. -/
def bemessungWortlaut (hbgTag : Nat) (art : Art) (vorher : List Nat) (laufend : Nat) (satz : Satz) : Nat :=
  mitZuschlag hbgTag (bglTag (basisMonat hbgTag art vorher laufend)) satz

/-- Bemessungsgrundlage mit der Rechtsprechung (OGH RS0135219): Werden die Sonderzahlungen
    ungeschmälert fortgezahlt (`sonderzahlungFortgezahlt`), entfällt der Zuschlag nach Abs 3. -/
def bemessung (hbgTag : Nat) (art : Art) (vorher : List Nat) (laufend : Nat) (satz : Satz)
    (sonderzahlungFortgezahlt : Bool) : Nat :=
  if sonderzahlungFortgezahlt then bglTag (basisMonat hbgTag art vorher laufend)
  else bemessungWortlaut hbgTag art vorher laufend satz

/-- § 125 Abs 1a: nach Wiedereingliederungsteilzeit die Summe aus dem aliquot zustehenden Entgelt und
    dem Wiedereingliederungsgeld (je Kalendertag, Cent). -/
def bemessungWiedereingliederung (aliquotesEntgelt wiedereingliederungsgeld : Nat) : Nat :=
  aliquotesEntgelt + wiedereingliederungsgeld

/-- Krankengeld-Tagessatz (§ 141) aus dem Monatsverdienst eines Dienstnehmers ohne Zuschlag, am
    `tag` des Krankenstands: Anschluss an `ASVG/Krankengeld`. -/
def tagessatzAusVerdienst (hbgTag monat tag : Nat) : Nat :=
  Krankengeld.tagessatz (bglTag (monatGekappt hbgTag monat)) tag

/-! ## Sätze -/

/-- Dienstnehmer: Der Monat vor dem Ende des vollen Entgelts zählt, spätere (ältere) nicht. -/
theorem dn_nimmt_letzten_monat (hbg : Nat) (m : Nat) (rest : List Nat) (l : Nat) :
    basisMonat hbg .dienstnehmer (m :: rest) l = monatGekappt hbg m := rfl

/-- Fehlt ein voriger Beitragszeitraum, gilt der laufende. -/
theorem ohne_vorzeitraum_laufender (hbg : Nat) (art : Art) (l : Nat) :
    basisMonat hbg art [] l = monatGekappt hbg l := by
  cases art <;> rfl

/-- Ab der Höchstbeitragsgrundlage kostet mehr Verdienst nichts: wer mehr als `30 * hbg` im Monat
    verdient, hat dieselbe Bemessungsgrundlage wie ein Verdienst genau in Höhe der Grenze. -/
theorem ueber_hoechstgrundlage_gleich (hbg v : Nat) (h : 30 * hbg ≤ v) :
    bglTag (monatGekappt hbg v) = bglTag (monatGekappt hbg (30 * hbg)) := by
  unfold bglTag monatGekappt
  have h1 : min v (30 * hbg) = 30 * hbg := Nat.min_eq_right h
  simp [h1]

/-- Mehr Verdienst ergibt nie ein niedrigeres Krankengeld (je Tag). -/
theorem tagessatz_monoton (hbg v v' tag : Nat) (h : v ≤ v') :
    tagessatzAusVerdienst hbg v tag ≤ tagessatzAusVerdienst hbg v' tag := by
  unfold tagessatzAusVerdienst Krankengeld.tagessatz bglTag monatGekappt
  have h1 : min v (30 * hbg) ≤ min v' (30 * hbg) := by omega
  have h2 : min v (30 * hbg) / 30 ≤ min v' (30 * hbg) / 30 := Nat.div_le_div_right h1
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h2)

/-- Das Krankengeld je Tag (ohne Zuschlag) ist höchstens 60 Prozent der Höchstbeitragsgrundlage. -/
theorem tagessatz_le_60_prozent_hbg (hbg v tag : Nat) :
    tagessatzAusVerdienst hbg v tag ≤ hbg * 60 / 100 := by
  unfold tagessatzAusVerdienst Krankengeld.tagessatz bglTag monatGekappt Krankengeld.prozentsatz
  have h1 : min v (30 * hbg) / 30 ≤ hbg := by omega
  have h2 : min v (30 * hbg) / 30 * (if 43 ≤ tag then 60 else 50) / 100 ≤ hbg * 60 / 100 := by
    apply Nat.div_le_div_right
    split
    · exact Nat.mul_le_mul h1 (Nat.le_refl _)
    · calc _ ≤ hbg * 50 := Nat.mul_le_mul h1 (Nat.le_refl _)
        _ ≤ hbg * 60 := by omega
  exact h2

/-- Das höchste Krankengeld 2026 (ohne Satzungszuschlag): 60 Prozent von 231 Euro, 13 860 Cent je
    Kalendertag (138,60 Euro), erreicht ab dem 43. Tag bei Verdienst ab der Höchstgrundlage. -/
theorem hoechstes_krankengeld_2026 :
    tagessatzAusVerdienst Beitragsgrundlage.hbgTag2026 693000 43 = 13860 ∧
    tagessatzAusVerdienst Beitragsgrundlage.hbgTag2026 2000000 100 = 13860 ∧
    tagessatzAusVerdienst Beitragsgrundlage.hbgTag2026 693000 1 = 11550 := by
  decide

/-- Der Zuschlag nach Abs 3 macht die Bemessungsgrundlage nie kleiner. -/
theorem zuschlag_nie_kleiner (hbg bgl : Nat) (p : Satz) : bgl ≤ mitZuschlag hbg bgl p := by
  unfold mitZuschlag
  exact Nat.le_add_right _ _

/-- Der Zuschlag ist nie größer als ein Sechstel der täglichen Höchstbeitragsgrundlage (Satzung § 21
    Abs 2 Satz 2). -/
theorem zuschlag_hoechstens_sechstel (hbg bgl : Nat) (p : Satz) : mitZuschlag hbg bgl p ≤ bgl + hbg / 6 := by
  unfold mitZuschlag
  exact Nat.add_le_add_left (Nat.min_le_right (bgl * p.zaehler / p.nenner) (hbg / 6)) bgl

/-- Befund: Bei 231 Euro Bemessungsgrundlage je Tag (Höchstgrundlage 2026) ergäben 17 Prozent 39,27 Euro,
    der Zuschlag ist aber auf 38,50 Euro gedeckelt; „ein Sechstel“ der Bemessungsgrundlage ergibt dasselbe
    (gedeckelt wäre bei Höchstgrundlage nichts mehr). -/
theorem zuschlag_gedeckelt :
    mitZuschlag Beitragsgrundlage.hbgTag2026 23100 satzBisFebruar2026 = 26950 ∧
    mitZuschlag Beitragsgrundlage.hbgTag2026 23100 satzAbMaerz2026 = 26950 ∧
    23100 * 17 / 100 = 3927 := by
  decide

/-- Mit der Rechtsprechung (RS0135219) ist die Bemessungsgrundlage nie höher als nach dem Wortlaut. -/
theorem rechtsprechung_le_wortlaut (hbg : Nat) (art : Art) (v : List Nat) (l : Nat) (p : Satz) (f : Bool) :
    bemessung hbg art v l p f ≤ bemessungWortlaut hbg art v l p := by
  unfold bemessung bemessungWortlaut
  cases f
  · simp
  · simp only [ite_true]
    exact zuschlag_nie_kleiner _ _ _

/-- Sind die drei letzten Monate gleich, ist die Bemessung des freien Dienstnehmers dieselbe wie
    die des Dienstnehmers. -/
theorem frei_gleiche_monate_wie_dn (hbg m l : Nat) :
    basisMonat hbg .freierDienstnehmer [m, m, m] l = basisMonat hbg .dienstnehmer [m, m, m] l := by
  unfold basisMonat
  simp only [List.take, List.map, List.foldl, List.length]
  omega

/-- Unterschied Wortlaut gegen Rechtsprechung: bei 2 400 Euro Monatsverdienst (8 000 Cent je Tag) und
    einem Satzungszuschlag von 17 Prozent (Satzung ÖGK bis 28. Februar 2026) 9 360 gegen 8 000 Cent je Tag,
    wenn die Sonderzahlungen fortgezahlt werden. -/
theorem wortlaut_ne_rechtsprechung :
    bemessungWortlaut 23100 .dienstnehmer [240000] 240000 satzBisFebruar2026 = 9360 ∧
    bemessung 23100 .dienstnehmer [240000] 240000 satzBisFebruar2026 true = 8000 ∧
    bemessungWortlaut 23100 .dienstnehmer [240000] 240000 satzBisFebruar2026
      ≠ bemessung 23100 .dienstnehmer [240000] 240000 satzBisFebruar2026 true := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Freier Dienstnehmer: Durchschnitt aus 2 100, 2 400 und 2 700 Euro ist 2 400 Euro; bei nur zwei
    Monaten (2 100 und 2 700) 2 400 Euro; ganz ohne Monat der laufende Monat. -/
theorem frei_durchschnitt_beispiel :
    basisMonat 23100 .freierDienstnehmer [210000, 240000, 270000] 0 = 240000 ∧
    basisMonat 23100 .freierDienstnehmer [210000, 270000] 0 = 240000 ∧
    basisMonat 23100 .freierDienstnehmer [] 300000 = 300000 := by
  decide

/-- Dienstnehmer, Bernd aus Fall 2.16: 2 400 Euro im letzten Beitragszeitraum, 80 Euro je Kalendertag;
    Krankengeld 40 Euro bis zum 42. Tag und 48 Euro ab dem 43. Tag (50 und 60 Prozent). -/
theorem bernd_monatsverdienst :
    bglTag (basisMonat 23100 .dienstnehmer [240000] 0) = 8000 ∧
    tagessatzAusVerdienst 23100 240000 10 = 4000 ∧
    tagessatzAusVerdienst 23100 240000 43 = 4800 := by
  decide

/-- Der Tagessatz stimmt mit dem Modul `ASVG/Krankengeld` überein. -/
theorem tagessatz_aus_verdienst (hbg monat tag : Nat) :
    tagessatzAusVerdienst hbg monat tag
      = Krankengeld.tagessatz (bglTag (monatGekappt hbg monat)) tag := rfl

/-- Wiedereingliederung: 1 200 Euro aliquotes Entgelt für 30 Tage (4 000 Cent je Tag) plus 20 Euro
    Wiedereingliederungsgeld je Tag. -/
example : bemessungWiedereingliederung 4000 2000 = 6000 := by decide

/-- Der Monat zählt nur bis zur Höchstgrundlage: bei 10 000 Euro Verdienst 6 930 Euro (231 Euro je
    Tag). -/
example : monatGekappt Beitragsgrundlage.hbgTag2026 1000000 = 693000 ∧
    bglTag (monatGekappt Beitragsgrundlage.hbgTag2026 1000000) = 23100 := by decide

end AustrianLawLean.ASVG.BemessungKrankengeld
