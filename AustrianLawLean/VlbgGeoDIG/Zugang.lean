import AustrianLawLean.GeoDIG.Gemeinsam

/-!
# Vorarlberg: Beschränkung des Zugangs der Öffentlichkeit und Nutzung durch öffentliche Stellen

Keine Rechtsauskunft. Siehe README.

Gesetz: Landes-Geodateninfrastrukturgesetz Vorarlberg, Gesetzesnummer 20000089, Fassung in Kraft am 1. Jänner 2027 (RIS-Abruf am
31. Dezember 2026; § 9 und § 11 in der Fassung LGBl. Nr. 37/2018).

* § 9 Abs 1: Beschränkung des Zugangs der Öffentlichkeit zu allen Diensten des § 7 Abs 1 aus den Gründen lit a bis c (öffentliche Sicherheit,
  Landesverteidigung, internationale Beziehungen).
* § 9 Abs 2: für die Dienste lit b bis e (Darstellung, Download, Transformation, Abrufdienste) zusätzlich die Gründe lit a bis g.
* § 9 Abs 4: bei Emissionen ist eine Beschränkung unter Berufung auf Abs 2 lit a, c, d und f unzulässig (nicht auf lit b, e und g).
* § 11 Abs 2: Zugang und Nutzung durch inländische öffentliche Geodatenstellen ist auszuschließen, wenn die Gründe lit a bis e zutreffen.

## Geltungsbeginn

§ 9 steht in dieser Fassung seit 18. Juli 2018 (frühere Fassung bis 17. Juli 2018 nicht gelesen), § 11 Abs 2 seit 18. Juli 2018. § 19 betrifft nur eine Novelle; das Stammgesetz tritt nach einer Inkrafttretensbestimmung in Kraft, die im Gesamttext nicht steht
(nicht gelesen). `beschraenktAm` gibt vor dem 18. Juli 2018 `offen`.

## Rechtsprechung

Keine Entscheidung gefunden: RIS-Suche nach dem Titel ‚Landes-Geodateninfrastrukturgesetz‘ (Vwgh, Lvwg, Vfgh) am 31. Dezember 2026.

## Befunde

* Vorarlberg nimmt bei Emissionen andere Gründe aus als Oberösterreich und Tirol. Das Verfahren und das Geschäftsgeheimnis fallen in allen
  drei Ländern weg; Personenbezug und Umweltschutz lässt nur Vorarlberg weiter gelten, dafür fallen dort auch das geistige Eigentum und die
  freiwillig überlassene Information weg (diesen Grund kennt nur Vorarlberg).
* Bei der Nutzung durch Behörden (§ 11 Abs 2) verlangt Vorarlberg ‚nachteilige Auswirkungen‘ und beim Personenbezug ein ‚überwiegendes‘
  Geheimhaltungsinteresse; Oberösterreich und Tirol verlangen eine Gefährdung und ein ‚schutzwürdiges‘.
* Bei Emissionen bleibt in Vorarlberg der Personenbezug ein Grund: Ein überwiegendes Geheimhaltungsinteresse kann den Zugang beschränken.
* Der Grund ‚Gerichtsverfahren‘ in § 9 Abs 2 lit b und § 11 Abs 2 lit a umfasst auch die disziplinarrechtlichen Untersuchungen; Oö und Tirol nennen nur die strafrechtlichen
  (für die Nutzung durch Behörden). Das Modell übernimmt den Wortlaut je Gesetz.

## Nicht modelliert

* § 9 Abs 3 (enge Auslegung, Abwägung): Annahme des Moduls, dass jede Grund-Wertung `ja` das Ergebnis der Abwägung schon enthält.
* Zustimmung Dritter (§ 3 Abs 2) und elektronische Abwicklung (§ 10 Abs 4): nicht modelliert.
* § 12 (ausländische Stellen): nicht modelliert, auch nicht die Entgeltfreiheit nach § 12 Abs 2.
* § 8 Abs 2 (Verknüpfung Dritter): keine Zugangsbeschränkung im Sinne dieses Moduls.

@nicht-modelliert 20000089/p9@LVB40035883/abs3: enge Auslegung und Abwägung im Einzelfall; Folge: ein Grund allein genügt nicht, das Interesse am Zugang kann überwiegen
@nicht-modelliert 20000089/p11@LVB40035884/abs1: Pflicht, den Zugang unter öffentlichen Stellen zu ermöglichen
-/

namespace AustrianLawLean.VlbgGeoDIG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GeoDIG

/-- Gründe des § 9 Abs 2 Vorarlberg, lit a bis g. `gericht` umfasst laufende Gerichtsverfahren und strafrechtliche oder disziplinarrechtliche
Untersuchungen (lit b). `freiwilligOhneZustimmung`: eine Person hat die Information freiwillig, ohne gesetzliche Pflicht, überlassen und
der Herausgabe nicht zugestimmt (lit f). -/
structure Abs2Gruende where
  verfahren : Wertung
  gericht : Wertung
  geschaeftsgeheimnis : Wertung
  geistigesEigentum : Wertung
  personenbezogen : Wertung
  freiwilligOhneZustimmung : Wertung
  umweltschutz : Wertung

/-- Beschränkung des Zugangs nach § 9 Vorarlberg für einen Dienst. Suchdienste: nur Abs 1. Die übrigen: auch Abs 2. Bei Emissionen (Abs 4)
fallen die Gründe lit a, c, d und f weg.
    @key 20000089/p9@LVB40035883/abs1 @key 20000089/p9@LVB40035883/abs2 @key 20000089/p9@LVB40035883/abs4 -/
def beschraenkt (d : Dienst) (e : Wertung) (a : Abs1Gruende) (b : Abs2Gruende) : Wertung :=
  match d with
  | .suche => a.beschraenkt
  | _ =>
    emissionsFilter e
      (oder a.beschraenkt (oder b.verfahren (oder b.gericht (oder b.geschaeftsgeheimnis (oder b.geistigesEigentum
        (oder b.personenbezogen (oder b.freiwilligOhneZustimmung b.umweltschutz)))))))
      (oder a.beschraenkt (oder b.gericht (oder b.personenbezogen b.umweltschutz)))

/-- Die Regel am Stichtag `stichtag`: vor dem 18. Juli 2018 (Beginn der Fassung von § 9) `offen`. -/
def beschraenktAm (stichtag : Datum) (d : Dienst) (e : Wertung) (a : Abs1Gruende) (b : Abs2Gruende) : Wertung :=
  amStichtag stichtag ⟨2018, 7, 18⟩ (beschraenkt d e a b)

/-- Nutzung durch eine inländische öffentliche Geodatenstelle (§ 11 Abs 2): ausgeschlossen, wenn einer der Gründe zutrifft.
    @key 20000089/p11@LVB40035884/abs2 -/
abbrev nutzungAusgeschlossen : NutzungGruende → Wertung :=
  NutzungGruende.ausgeschlossen

/-- Der Suchdienst folgt nur Abs 1. -/
theorem vlbgZugang_suche_nur_abs1 (e : Wertung) (a : Abs1Gruende) (b : Abs2Gruende) :
    beschraenkt .suche e a b = a.beschraenkt := rfl

/-- Bei Emissionen sperrt der Personenbezug (lit e) weiter: Gibt es kein anderes Hindernis, ist der Zugang beschränkt. -/
theorem vlbgZugang_emission_personenbezug_sperrt (a : Abs1Gruende) (b : Abs2Gruende)
    (ha : a.sicherheit = nein ∧ a.landesverteidigung = nein ∧ a.internationaleBeziehungen = nein)
    (hg : b.gericht = nein) (hp : b.personenbezogen = ja) :
    beschraenkt .darstellung ja a b = ja := by
  obtain ⟨h1, h2, h3⟩ := ha
  simp [beschraenkt, emissionsFilter, Abs1Gruende.beschraenkt, oder, h1, h2, h3, hg, hp]

/-- Beispiel: Bei Emissionen bleibt der Schutz der Umwelt (lit g) ein Grund, anders als in Oberösterreich und Tirol: beschränkt. -/
example : beschraenkt .download ja ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, nein, nein, ja⟩ = ja := by decide

/-- Beispiel: Bei Emissionen sperrt die freiwillig überlassene Information (lit f) nicht: nicht beschränkt. -/
example : beschraenkt .download ja ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, nein, ja, nein⟩ = nein := by decide

/-- Beispiel: Ohne Emissionen sperrt die freiwillig überlassene Information. -/
example : beschraenkt .download nein ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, nein, ja, nein⟩ = ja := by decide

/-- Beispiel: Bei Emissionen fällt das Geistige Eigentum (lit d) weg, es sperrt nicht: nicht beschränkt. -/
example : beschraenkt .darstellung ja ⟨nein, nein, nein⟩ ⟨nein, nein, nein, ja, nein, nein, nein⟩ = nein := by decide

/-- Beispiel: Ein Suchdienst wird durch die Landesverteidigung beschränkt. -/
example : beschraenkt .suche nein ⟨nein, ja, nein⟩ ⟨nein, nein, nein, nein, nein, nein, nein⟩ = ja := by decide

/-- Beispiel: Nutzung durch eine Behörde, wenn die Gerichtsverfahren oder disziplinarische Untersuchungen gefährdet würden: ausgeschlossen. -/
example : nutzungAusgeschlossen ⟨ja, nein, nein, nein, nein⟩ = ja := by decide
example : nutzungAusgeschlossen ⟨nein, nein, nein, nein, nein⟩ = nein := by decide

/-! Grenze der Fassung: am Vortag `offen`, am ersten Tag das Ergebnis der Regel. -/
example : beschraenktAm ⟨2018, 7, 17⟩ .suche nein ⟨ja, nein, nein⟩ ⟨nein, nein, nein, nein, nein, nein, nein⟩ = offen := by decide +kernel
example : beschraenktAm ⟨2018, 7, 18⟩ .suche nein ⟨ja, nein, nein⟩ ⟨nein, nein, nein, nein, nein, nein, nein⟩ = ja := by decide +kernel

end AustrianLawLean.VlbgGeoDIG
