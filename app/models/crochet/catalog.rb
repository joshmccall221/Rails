module Crochet
  # The full library of customizable parts and their crochet instructions.
  module Catalog
    def self.parts
      @parts ||= [
        PartDefinition.new(key: "body", label: "Body", options: body_options),
        PartDefinition.new(key: "head", label: "Head", options: head_options),
        PartDefinition.new(key: "ears", label: "Ears", options: ear_options),
        PartDefinition.new(key: "eyes", label: "Eyes", options: eye_options),
        PartDefinition.new(key: "nose", label: "Nose", options: nose_options),
        PartDefinition.new(key: "tail", label: "Tail", options: tail_options),
        PartDefinition.new(key: "limbs", label: "Arms & Legs", options: limb_options),
      ]
    end

    def self.find_part(key)
      parts.find { |p| p.key == key.to_s }
    end

    def self.find_option(part_key, option_key)
      find_part(part_key)&.option(option_key)
    end

    def self.body_options
      [
        PartOption.new(
          key: "round",
          name: "Round Body",
          summary: "A classic plump sphere body.",
          rounds: [
            "Rnd 1: 6 sc in magic ring (6)",
            "Rnd 2: inc in each st around (12)",
            "Rnd 3: (sc 1, inc) x6 (18)",
            "Rnd 4: (sc 2, inc) x6 (24)",
            "Rnd 5: (sc 3, inc) x6 (30)",
            "Rnds 6-11: sc around (30) [6 rounds even]",
            "Rnd 12: (sc 3, dec) x6 (24)",
            "Rnd 13: (sc 2, dec) x6 (18) — begin stuffing firmly",
            "Rnd 14: (sc 1, dec) x6 (12)",
            "Rnd 15: dec x6 (6)",
            "Fasten off, leaving a long tail for attaching the head.",
          ]
        ),
        PartOption.new(
          key: "oval",
          name: "Oval Body",
          summary: "A taller, egg-shaped body.",
          rounds: [
            "Rnd 1: 6 sc in magic ring (6)",
            "Rnd 2: inc in each st around (12)",
            "Rnd 3: (sc 1, inc) x6 (18)",
            "Rnd 4: (sc 2, inc) x6 (24)",
            "Rnds 5-14: sc around (24) [10 rounds even, for an elongated egg shape]",
            "Rnd 15: (sc 2, dec) x6 (18)",
            "Rnd 16: (sc 1, dec) x6 (12) — begin stuffing firmly",
            "Rnd 17: dec x6 (6)",
            "Fasten off, leaving a long tail for attaching the head.",
          ]
        ),
        PartOption.new(
          key: "chubby",
          name: "Chubby Body",
          summary: "An extra-round, wide belly body.",
          rounds: [
            "Rnd 1: 6 sc in magic ring (6)",
            "Rnd 2: inc in each st around (12)",
            "Rnd 3: (sc 1, inc) x6 (18)",
            "Rnd 4: (sc 2, inc) x6 (24)",
            "Rnd 5: (sc 3, inc) x6 (30)",
            "Rnd 6: (sc 4, inc) x6 (36)",
            "Rnds 7-11: sc around (36) [5 rounds even]",
            "Rnd 12: (sc 4, dec) x6 (30)",
            "Rnd 13: (sc 3, dec) x6 (24)",
            "Rnd 14: (sc 2, dec) x6 (18) — begin stuffing firmly",
            "Rnd 15: (sc 1, dec) x6 (12)",
            "Rnd 16: dec x6 (6)",
            "Fasten off, leaving a long tail for attaching the head.",
          ]
        ),
      ]
    end

    def self.head_options
      [
        PartOption.new(
          key: "round",
          name: "Round Head",
          summary: "A simple round ball head.",
          rounds: [
            "Rnd 1: 6 sc in magic ring (6)",
            "Rnd 2: inc in each st around (12)",
            "Rnd 3: (sc 1, inc) x6 (18)",
            "Rnd 4: (sc 2, inc) x6 (24)",
            "Rnds 5-8: sc around (24) [4 rounds even — attach eyes/nose during this stretch]",
            "Rnd 9: (sc 2, dec) x6 (18)",
            "Rnd 10: (sc 1, dec) x6 (12) — stuff firmly",
            "Rnd 11: dec x6 (6)",
            "Fasten off, leaving a long tail for sewing to the body.",
          ]
        ),
        PartOption.new(
          key: "oval",
          name: "Oval Head",
          summary: "A slightly elongated head, great for longer muzzles.",
          rounds: [
            "Rnd 1: 6 sc in magic ring (6)",
            "Rnd 2: inc in each st around (12)",
            "Rnd 3: (sc 1, inc) x6 (18)",
            "Rnds 4-9: sc around (18) [6 rounds even — attach eyes/nose during this stretch]",
            "Rnd 10: (sc 1, dec) x6 (12) — stuff firmly",
            "Rnd 11: dec x6 (6)",
            "Fasten off, leaving a long tail for sewing to the body.",
          ]
        ),
        PartOption.new(
          key: "heart",
          name: "Heart-Shaped Head",
          summary: "A sweet cat-like head with a soft dip at the top.",
          rounds: [
            "Rnd 1: 6 sc in magic ring (6)",
            "Rnd 2: inc in each st around (12)",
            "Rnd 3: (sc 1, inc) x6 (18)",
            "Rnd 4: (sc 2, inc) x6 (24)",
            "Rnds 5-7: sc around (24) [3 rounds even]",
            "Rnd 8: sc 10, dec, sc 1, dec, sc 8 (22) — this pinches in a small notch at the back-top to start the heart dip",
            "Rnd 9: sc around (22)",
            "Rnd 10: (sc 2, dec) x5, sc 2 (17) — stuff firmly",
            "Rnd 11: (sc 1, dec) x5, sc 2 (12)",
            "Rnd 12: dec x6 (6)",
            "Fasten off, leaving a long tail for sewing to the body.",
          ]
        ),
      ]
    end

    def self.ear_options
      [
        PartOption.new(
          key: "floppy",
          name: "Floppy Ears",
          summary: "Soft, drooping ears worked flat (great for dogs/rabbits).",
          rounds: [
            "Worked flat in rows. Make 2.",
            "Row 1: Ch 8.",
            "Row 2: Sc in 2nd ch from hook and in each ch across, turn. (7)",
            "Rows 3-6: Ch 1, sc in each st across, turn. (7) [4 rows even]",
            "Row 7: Ch 1, (sc 2tog, sc 1) twice, sc 1, turn. (5)",
            "Fasten off, leaving a long tail.",
            "Fold each ear in half lengthwise to give it a gentle curve, then sew the flat top edge to the head so the ear hangs down.",
          ]
        ),
        PartOption.new(
          key: "pointed",
          name: "Pointed Ears",
          summary: "Alert, tapered ears for cats and foxes.",
          rounds: [
            "Worked in rounds. Make 2.",
            "Rnd 1: 6 sc in magic ring (6)",
            "Rnd 2: inc in each st around (12)",
            "Rnd 3: sc around (12)",
            "Rnd 4: (sc 2, dec) x3 (9)",
            "Rnd 5: sc around (9)",
            "Rnd 6: (sc 1, dec) x3 (6)",
            "Fasten off, leaving a long tail.",
            "Flatten each ear slightly and sew to the top of the head with the points angled outward.",
          ]
        ),
        PartOption.new(
          key: "round",
          name: "Round Ears",
          summary: "Small flat discs for bears and mice.",
          rounds: [
            "Worked in rounds. Make 2.",
            "Rnd 1: 6 sc in magic ring (6)",
            "Rnd 2: inc in each st around (12)",
            "Rnd 3: (sc 1, inc) x6 (18)",
            "Fasten off, leaving a long tail.",
            "Do not stuff. Flatten into a disc and sew the flat side directly against the head.",
          ]
        ),
      ]
    end

    def self.eye_options
      [
        PartOption.new(
          key: "safety",
          name: "Safety Eyes",
          summary: "Crisp plastic safety eyes.",
          rounds: [
            "Before closing the final rounds of the head, insert a pair of plastic safety eyes through the front of the work at the head's widest point, spacing them 5-6 stitches apart with the center-back seam between them.",
            "Push the washer backing on firmly from inside the head before continuing to stuff and close.",
          ],
          note: "Choose an eye size that suits the scale of the head (typically 9-12mm).",
          extra_materials: ["1 pair plastic safety eyes"]
        ),
        PartOption.new(
          key: "embroidered",
          name: "Embroidered Eyes",
          summary: "Soft yarn or floss eyes — no hardware needed.",
          rounds: [
            "With black yarn or embroidery floss, work 2-3 small straight stitches stacked on top of each other to form a solid oval at each eye position, securing the ends inside the head before stuffing and closing.",
          ],
          extra_materials: ["Scrap black yarn or embroidery floss"]
        ),
        PartOption.new(
          key: "sleepy",
          name: "Sleepy Eyes",
          summary: "Closed, content-looking eyes.",
          rounds: [
            "With black yarn or embroidery floss, embroider a gently curved arc (3-4 small backstitches) at each eye position, with a tiny upward stitch at the outer corner to suggest a lash.",
          ],
          extra_materials: ["Scrap black yarn or embroidery floss"]
        ),
        PartOption.new(
          key: "anime",
          name: "Large Anime Eyes",
          summary: "Oversized expressive eyes with a glossy highlight.",
          rounds: [
            "Before closing the final rounds of the head, insert a pair of large (12-14mm) plastic safety eyes at the head's widest point, spacing them 5-6 stitches apart.",
            "With white yarn or a small dot of white felt, stitch a small highlight onto the lower-outer edge of each eye, then backstitch a thin black line along the top edge of each eye for an eyelid.",
          ],
          extra_materials: ["1 pair plastic safety eyes (12-14mm)", "Scrap white yarn or felt"]
        ),
      ]
    end

    def self.nose_options
      [
        PartOption.new(
          key: "triangle",
          name: "Triangle Nose",
          summary: "A neat embroidered triangle nose.",
          rounds: [
            "With contrast yarn, embroider a small solid triangle centered below and between the eyes by stacking 3 horizontal satin stitches of decreasing length.",
          ],
          extra_materials: ["Scrap contrast yarn"]
        ),
        PartOption.new(
          key: "round",
          name: "Round Nose",
          summary: "A tiny crocheted ball nose.",
          rounds: [
            "Rnd 1: 5 sc in magic ring (5)",
            "Rnd 2: sc around (5)",
            "Fasten off, leaving a long tail. Stuff with a small pinch of fiberfill and sew on between the eyes.",
          ]
        ),
        PartOption.new(
          key: "snout",
          name: "Snout / Muzzle",
          summary: "A protruding muzzle for dogs and bears.",
          rounds: [
            "Rnd 1: 6 sc in magic ring (6)",
            "Rnd 2: inc in each st around (12)",
            "Rnd 3: (sc 1, inc) x6 (18)",
            "Rnd 4: sc around (18)",
            "Fasten off, leaving a long tail. Stuff lightly and sew to the lower-center of the face.",
            "With black yarn, embroider a small triangle nose at the top of the snout and a vertical stitch down to a horizontal smile for the mouth.",
          ],
          extra_materials: ["Scrap black yarn for nose & mouth"]
        ),
      ]
    end

    def self.tail_options
      [
        PartOption.new(
          key: "pompom",
          name: "Pom-Pom Tail",
          summary: "A round, fluffy pom-pom tail.",
          rounds: [
            "Wrap yarn 60-80 times around your fingers or a pom-pom maker.",
            "Tie tightly through the center with a separate strand, cut the loops, and trim into a neat round pom-pom.",
            "Stitch securely to the center back of the body.",
          ]
        ),
        PartOption.new(
          key: "curly",
          name: "Long Curly Tail",
          summary: "A spiraling pig-like tail.",
          rounds: [
            "Ch 18.",
            "Work 3 sc in each chain across — overstuffing the chain with stitches forces it to curl into a spiral.",
            "Fasten off and sew the straight end to the back of the body.",
          ]
        ),
        PartOption.new(
          key: "stub",
          name: "Short Stub Tail",
          summary: "A tiny rounded nub of a tail.",
          rounds: [
            "Rnd 1: 5 sc in magic ring (5)",
            "Rnd 2: sc around (5)",
            "Fasten off, leaving a long tail. Stuff lightly and sew flush to the back of the body.",
          ]
        ),
        PartOption.new(
          key: "fluffy",
          name: "Fluffy Tail",
          summary: "A textured, furry tail.",
          rounds: [
            "Rnd 1: 6 sc in magic ring (6)",
            "Rnd 2: inc in each st around (12)",
            "Rnds 3-5: work loop stitch in each st around (12) [3 rounds — insert hook, wrap yarn around two fingers, pull through, sc to lock each loop]",
            "Fasten off, leaving a long tail. Trim the loops to an even fluffy pouf and sew to the back of the body.",
          ]
        ),
      ]
    end

    def self.limb_options
      [
        PartOption.new(
          key: "stubby",
          name: "Stubby Limbs",
          summary: "Short, cute little arms and legs.",
          rounds: [
            "Make 4 identical pieces.",
            "Rnd 1: 6 sc in magic ring (6)",
            "Rnd 2: inc in each st around (12)",
            "Rnds 3-5: sc around (12) [3 rounds even]",
            "Fasten off, leaving a long tail. Stuff lightly and sew flush against the body — two near the top as arms, two underneath as legs.",
          ]
        ),
        PartOption.new(
          key: "long",
          name: "Long Limbs",
          summary: "Dangly, poseable arms and legs.",
          rounds: [
            "Make 4 identical pieces.",
            "Rnd 1: 6 sc in magic ring (6)",
            "Rnd 2: inc in each st around (12)",
            "Rnds 3-9: sc around (12) [7 rounds even]",
            "Fasten off, leaving a long tail. Stuff only the lower half, leaving the top flat, and sew on as elongated dangly arms and legs.",
          ]
        ),
        PartOption.new(
          key: "paws",
          name: "Limbs with Paw Pads",
          summary: "Limbs with a contrast-color paw tip.",
          rounds: [
            "Make 4 identical pieces.",
            "Rnd 1: with contrast color, 6 sc in magic ring (6)",
            "Rnd 2: switch to main color, inc in each st around (12)",
            "Rnds 3-5: sc around (12) [3 rounds even]",
            "Fasten off, leaving a long tail. Stuff lightly and sew on so the contrast round sits at the tip as a visible paw pad.",
          ],
          extra_materials: ["Scrap contrast yarn for paw pads"]
        ),
      ]
    end
  end
end
