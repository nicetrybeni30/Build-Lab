module PriceNormalizers
  class PcExpress
    def self.normalize(raw)
      return nil if raw.nil?

      name = raw.upcase.strip

      # Remove OEM tags
      name = name.gsub(/\bOEM\b/, "").strip

      # Intel CPUs (e.g. 12400, 10105)
      if name.match?(/^\d{5}$/)
        return "INTEL CORE I#{name}"
      end

      # will work on this next week
      # AMD Ryzen APUs (e.g. 5600G)
      if name.match?(/^\d{4,5}G$/)
        return "AMD RYZEN #{name}"
      end

      name
    end
  end
end
