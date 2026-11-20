class ProsController < ApplicationController
  def show
    render inertia: "Pros/Show", props: {
      customer_id: current_user.id.to_s,
      products: [
        {id: "dailygrind.pro.lifetime", name: "Lifetime", price: "$19.99", cta: "Unlock forever"},
        {id: "dailygrind.pro.monthly", name: "Monthly", price: "$2.99/month", cta: "Subscribe"}
      ]
    }
  end
end
